/* ABC-001. Synthetic teaching protocol; no patient records. Run in a clean directory with an ABC001 subfolder. */
options validvarname=upcase linesize=200 nodate nonumber;
data DM;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SUBJID $3
 RFSTDTC $19
 RFENDTC $19
 RFXSTDTC $19
 RFXENDTC $19
 RFICDTC $19
 RFPENDTC $19
 DTHDTC $19
 DTHFL $1
 SITEID $2
 BRTHDTC $10
 AGE 8
 AGEU $5
 SEX $1
 RACE $5
 ARMCD $1
 ARM $7
 ACTARMCD $1
 ACTARM $7
 ARMNRS $14
 ACTARMUD $1
 COUNTRY $3
 DMDTC $19
 DMDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SUBJID='Subject Identifier for the Study'
 RFSTDTC='Subject Reference Start Date/Time'
 RFENDTC='Subject Reference End Date/Time'
 RFXSTDTC='Date/Time of First Study Treatment'
 RFXENDTC='Date/Time of Last Study Treatment'
 RFICDTC='Date/Time of Informed Consent'
 RFPENDTC='Date/Time of End of Participation'
 DTHDTC='Date/Time of Death'
 DTHFL='Subject Death Flag'
 SITEID='Study Site Identifier'
 BRTHDTC='Date/Time of Birth'
 AGE='Age'
 AGEU='Age Units'
 SEX='Sex'
 RACE='Race'
 ARMCD='Planned Arm Code'
 ARM='Description of Planned Arm'
 ACTARMCD='Actual Arm Code'
 ACTARM='Description of Actual Arm'
 ARMNRS='Reason Arm and/or Actual Arm is Null'
 ACTARMUD='Description of Unplanned Actual Arm'
 COUNTRY='Country'
 DMDTC='Date/Time of Collection'
 DMDY='Study Day of Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SUBJID :$3.
 RFSTDTC :$19.
 RFENDTC :$19.
 RFXSTDTC :$19.
 RFXENDTC :$19.
 RFICDTC :$19.
 RFPENDTC :$19.
 DTHDTC :$19.
 DTHFL :$1.
 SITEID :$2.
 BRTHDTC :$10.
 AGE
 AGEU :$5.
 SEX :$1.
 RACE :$5.
 ARMCD :$1.
 ARM :$7.
 ACTARMCD :$1.
 ACTARM :$7.
 ARMNRS :$14.
 ACTARMUD :$1.
 COUNTRY :$3.
 DMDTC :$19.
 DMDY;
_refday=input(substr(rfstdtc,1,10),?? yymmdd10.); drop _refday;
if not missing(DMDTC) and not missing(_refday) then do; DMDY=input(substr(DMDTC,1,10),yymmdd10.)-_refday; if DMDY>=0 then DMDY=DMDY+1; end;else call missing(DMDY);
age=intck('year',input(brthdtc,yymmdd10.),input(substr(rficdtc,1,10),yymmdd10.),'continuous');
datalines4;
ABC-001|DM|ABC-001-001|001|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-20T09:00:00|2024-03-15T12:00:00|2024-03-15T12:00:00|Y|01|1969-01-15|55|YEARS|F|ASIAN|A|Drug A|A|Drug A|||USA|2024-02-20T10:00:00|-9
ABC-001|DM|ABC-001-002|002|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-20T09:00:00|2024-03-28T12:00:00|||01|1984-01-15|40|YEARS|F|ASIAN|B|Placebo|B|Placebo|||USA|2024-02-20T10:00:00|-9
ABC-001|DM|ABC-001-003|003|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-20T09:00:00|2024-03-28T12:00:00|||01|1974-01-15|50|YEARS|M|ASIAN|A|Drug A|A|Drug A|||USA|2024-02-20T10:00:00|-9
ABC-001|DM|ABC-001-004|004|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-29T09:00:00|2024-03-13T09:00:00|2024-02-20T09:00:00|2024-03-28T12:00:00|||01|1964-01-15|60|YEARS|M|ASIAN|B|Placebo|B|Placebo|||USA|2024-02-20T10:00:00|-9
ABC-001|DM|ABC-001-007|007|||||2024-02-20T09:00:00|2024-02-23T12:00:00|||01|1998-01-15|26|YEARS|F|ASIAN|||||SCREEN FAILURE||USA|2024-02-20T10:00:00|
ABC-001|DM|ABC-001-008|008|||||2024-02-20T09:00:00|2024-02-23T12:00:00|||01|1998-01-15|26|YEARS|F|ASIAN|||||SCREEN FAILURE||USA|2024-02-20T10:00:00|
;;;;
run;
data POOLDEF;
length STUDYID $7
 POOLID $2
 USUBJID $11;
label STUDYID='Study Identifier'
 POOLID='Pool Identifier'
 USUBJID='Unique Subject Identifier';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 POOLID :$2.
 USUBJID :$11.;
datalines4;
ABC-001|P1|ABC-001-001
ABC-001|P1|ABC-001-003
;;;;
run;
proc sql;
create table reference_days as
 select usubjid as _who length=16,case when missing(rfstdtc) then . else input(substr(rfstdtc,1,10),yymmdd10.) end as _refday from dm
 union all
 select p.poolid as _who, min(input(substr(d.rfstdtc,1,10),yymmdd10.)) as _refday
 from pooldef p left join dm d on p.studyid=d.studyid and p.usubjid=d.usubjid
 group by p.poolid having count(*)=count(d.rfstdtc) and count(distinct substr(d.rfstdtc,1,10))=1;
quit;
data AE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 AESEQ 8
 AETERM $8
 AELLT $8
 AELLTCD 8
 AEDECOD $8
 AEPTCD 8
 AEHLT $13
 AEHLTCD 8
 AEHLGT $9
 AEHLGTCD 8
 AEBODSYS $24
 AEBDSYCD 8
 AESOC $24
 AESOCCD 8
 AESER $1
 AEACN $16
 AEREL $7
 AEOUT $18
 EPOCH $9
 AESTDTC $19
 AEENDTC $19
 AESTDY 8
 AEENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 AESEQ='Sequence Number'
 AETERM='Reported Term for the Adverse Event'
 AELLT='Lowest Level Term'
 AELLTCD='Lowest Level Term Code'
 AEDECOD='Dictionary-Derived Term'
 AEPTCD='Preferred Term Code'
 AEHLT='High Level Term'
 AEHLTCD='High Level Term Code'
 AEHLGT='High Level Group Term'
 AEHLGTCD='High Level Group Term Code'
 AEBODSYS='Body System or Organ Class'
 AEBDSYCD='Body System or Organ Class Code'
 AESOC='Primary System Organ Class'
 AESOCCD='Primary System Organ Class Code'
 AESER='Serious Event'
 AEACN='Action Taken with Study Treatment'
 AEREL='Causality'
 AEOUT='Outcome of Adverse Event'
 EPOCH='Epoch'
 AESTDTC='Start Date/Time of Adverse Event'
 AEENDTC='End Date/Time of Adverse Event'
 AESTDY='Study Day of Start of Adverse Event'
 AEENDY='Study Day of End of Adverse Event';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 AESEQ
 AETERM :$8.
 AELLT :$8.
 AELLTCD
 AEDECOD :$8.
 AEPTCD
 AEHLT :$13.
 AEHLTCD
 AEHLGT :$9.
 AEHLGTCD
 AEBODSYS :$24.
 AEBDSYCD
 AESOC :$24.
 AESOCCD
 AESER :$1.
 AEACN :$16.
 AEREL :$7.
 AEOUT :$18.
 EPOCH :$9.
 AESTDTC :$19.
 AEENDTC :$19.
 AESTDY
 AEENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(AESTDTC) and not missing(_refday) then do; AESTDY=input(substr(AESTDTC,1,10),yymmdd10.)-_refday; if AESTDY>=0 then AESTDY=AESTDY+1; end;else call missing(AESTDY);
if not missing(AEENDTC) and not missing(_refday) then do; AEENDY=input(substr(AEENDTC,1,10),yymmdd10.)-_refday; if AEENDY>=0 then AEENDY=AEENDY+1; end;else call missing(AEENDY);
datalines4;
ABC-001|AE|ABC-001-001|1|HEADACHE|Headache|10019211|Headache|10019211|Headaches NEC|10019233|Headaches|10019231|Nervous system disorders|10029205|Nervous system disorders|10029205|N|DOSE NOT CHANGED|RELATED|RECOVERED/RESOLVED|TREATMENT|2024-02-29T11:00:00|2024-02-29T16:00:00|1|1
;;;;
run;
data AG;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 AGSEQ 8
 AGTRT $9
 AGCAT $15
 AGPRESP $1
 AGOCCUR $1
 VISITNUM 8
 EPOCH $9
 AGSTDTC $19
 AGENDTC $19
 AGSTDY 8
 AGENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 AGSEQ='Sequence Number'
 AGTRT='Reported Agent Name'
 AGCAT='Category for Agent'
 AGPRESP='AG Pre-Specified'
 AGOCCUR='AG Occurrence'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 AGSTDTC='Start Date/Time of Agent'
 AGENDTC='End Date/Time of Agent'
 AGSTDY='Study Day of Start of Agent'
 AGENDY='Study Day of End of Agent';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 AGSEQ
 AGTRT :$9.
 AGCAT :$15.
 AGPRESP :$1.
 AGOCCUR :$1.
 VISITNUM
 EPOCH :$9.
 AGSTDTC :$19.
 AGENDTC :$19.
 AGSTDY
 AGENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(AGSTDTC) and not missing(_refday) then do; AGSTDY=input(substr(AGSTDTC,1,10),yymmdd10.)-_refday; if AGSTDY>=0 then AGSTDY=AGSTDY+1; end;else call missing(AGSTDY);
if not missing(AGENDTC) and not missing(_refday) then do; AGENDY=input(substr(AGENDTC,1,10),yymmdd10.)-_refday; if AGENDY>=0 then AGENDY=AGENDY+1; end;else call missing(AGENDY);
datalines4;
ABC-001|AG|ABC-001-001|1|HISTAMINE|CHALLENGE AGENT|Y|Y|2|TREATMENT|2024-02-29T10:15:00|2024-02-29T10:15:00|1|1
ABC-001|AG|ABC-001-001|2|HISTAMINE|CHALLENGE AGENT|Y|Y|3|TREATMENT|2024-03-07T10:15:00|2024-03-07T10:15:00|8|8
;;;;
run;
data BE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 BESEQ 8
 BEREFID $2
 BETERM $19
 VISITNUM 8
 EPOCH $9
 BEDTC $19
 BESTDTC $19
 BEENDTC $19
 BEDY 8
 BESTDY 8
 BEENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 BESEQ='Sequence Number'
 BEREFID='Reference ID'
 BETERM='Reported Term for the Biospecimen Event'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 BEDTC='Date/Time of Specimen Collection'
 BESTDTC='Start Date/Time of Biospecimen Event'
 BEENDTC='End Date/Time of Biospecimen Event'
 BEDY='Study Day of Visit/Collection/Exam'
 BESTDY='Study Day of Start of Biospecimen Event'
 BEENDY='Study Day of End of Biospecimen Event';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 BESEQ
 BEREFID :$2.
 BETERM :$19.
 VISITNUM
 EPOCH :$9.
 BEDTC :$19.
 BESTDTC :$19.
 BEENDTC :$19.
 BESTDY
 BEENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
/* IG 4.4.4: BEDTC is the specimen date, not the event start. */
call missing(bedy);
if not missing(_refday) and prxmatch('/^[0-9]{4}-[0-9]{2}-[0-9]{2}(T|$)/',strip(bedtc)) then do;
  _collected=input(substr(bedtc,1,10),?? yymmdd10.);
  if not missing(_collected) then bedy=_collected-_refday+(_collected>=_refday);
end;
drop _collected;
if not missing(BESTDTC) and not missing(_refday) then do; BESTDY=input(substr(BESTDTC,1,10),yymmdd10.)-_refday; if BESTDY>=0 then BESTDY=BESTDY+1; end;else call missing(BESTDY);
if not missing(BEENDTC) and not missing(_refday) then do; BEENDY=input(substr(BEENDTC,1,10),yymmdd10.)-_refday; if BEENDY>=0 then BEENDY=BEENDY+1; end;else call missing(BEENDY);
datalines4;
ABC-001|BE|ABC-001-001|1|S1|SPECIMEN COLLECTION|2|TREATMENT|2024-02-29T10:00:00|2024-02-29T10:00:00||1|
ABC-001|BE|ABC-001-001|2|S4|SPECIMEN COLLECTION|2|TREATMENT|2024-02-29T11:00:00|2024-02-29T11:00:00|2024-02-29T11:30:00|1|1
;;;;
run;
data BS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 BSSEQ 8
 BSREFID $2
 BSTESTCD $4
 BSTEST $13
 BSCAT $15
 BSORRES $5
 BSORRESU $4
 BSSTRESC $5
 BSSTRESN 8
 BSSTRESU $4
 VISITNUM 8
 EPOCH $9
 BSDTC $10
 BSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 BSSEQ='Sequence Number'
 BSREFID='Reference ID'
 BSTESTCD='Biospecimen Test Short Name'
 BSTEST='Biospecimen Test Name'
 BSCAT='Category for Biospecimen Test'
 BSORRES='Result or Finding in Original Units'
 BSORRESU='Original Units'
 BSSTRESC='Character Result/Finding in Std Format'
 BSSTRESN='Numeric Result/Finding in Standard Units'
 BSSTRESU='Standard Units'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 BSDTC='Date/Time of Specimen Collection'
 BSDY='Study Day of Specimen Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 BSSEQ
 BSREFID :$2.
 BSTESTCD :$4.
 BSTEST :$13.
 BSCAT :$15.
 BSORRES :$5.
 BSORRESU :$4.
 BSSTRESC :$5.
 BSSTRESN
 BSSTRESU :$4.
 VISITNUM
 EPOCH :$9.
 BSDTC :$10.
 BSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(BSDTC) and not missing(_refday) then do; BSDY=input(substr(BSDTC,1,10),yymmdd10.)-_refday; if BSDY>=0 then BSDY=BSDY+1; end;else call missing(BSDY);
datalines4;
ABC-001|BS|ABC-001-001|1|S1|CONC|Concentration|QUALITY CONTROL|<2000|ug/L|<2000||ug/L|2|TREATMENT|2024-02-29|1
ABC-001|BS|ABC-001-001|2|S4|CONC|Concentration|QUALITY CONTROL|2300|ug/L|2300|2300|ug/L|2|TREATMENT|2024-02-29|1
;;;;
run;
data CE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 CESEQ 8
 CETERM $12
 CEPRESP $1
 CEOCCUR $1
 CESEV $4
 CETOXGR $1
 EPOCH $9
 CESTDTC $10
 CESTDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 CESEQ='Sequence Number'
 CETERM='Reported Term for the Clinical Event'
 CEPRESP='Clinical Event Pre-specified'
 CEOCCUR='Clinical Event Occurrence'
 CESEV='Severity/Intensity'
 CETOXGR='Standard Toxicity Grade'
 EPOCH='Epoch'
 CESTDTC='Start Date/Time of Clinical Event'
 CESTDY='Study Day of Start of Event';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 CESEQ
 CETERM :$12.
 CEPRESP :$1.
 CEOCCUR :$1.
 CESEV :$4.
 CETOXGR :$1.
 EPOCH :$9.
 CESTDTC :$10.
 CESTDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(CESTDTC) and not missing(_refday) then do; CESTDY=input(substr(CESTDTC,1,10),yymmdd10.)-_refday; if CESTDY>=0 then CESTDY=CESTDY+1; end;else call missing(CESTDY);
datalines4;
ABC-001|CE|ABC-001-001|1|HYPERTENSION|Y|Y|MILD|1|TREATMENT|2024-03-01|2
;;;;
run;
data CM;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 CMSEQ 8
 CMTRT $13
 CMDECOD $11
 CMDOSE 8
 CMDOSU $2
 EPOCH $9
 CMSTDTC $19
 CMENDTC $19
 CMSTDY 8
 CMENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 CMSEQ='Sequence Number'
 CMTRT='Reported Name of Drug, Med, or Therapy'
 CMDECOD='Standardized Medication Name'
 CMDOSE='Dose per Administration'
 CMDOSU='Dose Units'
 EPOCH='Epoch'
 CMSTDTC='Start Date/Time of Medication'
 CMENDTC='End Date/Time of Medication'
 CMSTDY='Study Day of Start of Medication'
 CMENDY='Study Day of End of Medication';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 CMSEQ
 CMTRT :$13.
 CMDECOD :$11.
 CMDOSE
 CMDOSU :$2.
 EPOCH :$9.
 CMSTDTC :$19.
 CMENDTC :$19.
 CMSTDY
 CMENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(CMSTDTC) and not missing(_refday) then do; CMSTDY=input(substr(CMSTDTC,1,10),yymmdd10.)-_refday; if CMSTDY>=0 then CMSTDY=CMSTDY+1; end;else call missing(CMSTDY);
if not missing(CMENDTC) and not missing(_refday) then do; CMENDY=input(substr(CMENDTC,1,10),yymmdd10.)-_refday; if CMENDY>=0 then CMENDY=CMENDY+1; end;else call missing(CMENDY);
datalines4;
ABC-001|CM|ABC-001-001|1|ACETAMINOPHEN|PARACETAMOL|500|mg|TREATMENT|2024-02-29T12:00:00|2024-02-29T12:00:00|1|1
;;;;
run;
data CO;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 COSEQ 8
 COVAL $62
 CODTC $19
 CODY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 COSEQ='Sequence Number'
 COVAL='Comment'
 CODTC='Date/Time of Comment'
 CODY='Study Day of Comment';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 COSEQ
 COVAL :$62.
 CODTC :$19.
 CODY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(CODTC) and not missing(_refday) then do; CODY=input(substr(CODTC,1,10),yymmdd10.)-_refday; if CODY>=0 then CODY=CODY+1; end;else call missing(CODY);
datalines4;
ABC-001|CO|ABC-001-001|1|Participant reported complete resolution of headache on day 1.|2024-02-29T16:30:00|1
;;;;
run;
data CP;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 CPSEQ 8
 CPREFID $2
 CPTESTCD $5
 CPTEST $22
 CPMRKSTR $18
 CPORRES $4
 CPORRESU $13
 CPRESTYP $15
 CPSTRESC $4
 CPSTRESN 8
 CPSTRESU $1
 CPSPEC $5
 VISITNUM 8
 EPOCH $9
 CPDTC $10
 CPDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 CPSEQ='Sequence Number'
 CPREFID='Reference ID'
 CPTESTCD='Test or Examination Short Name'
 CPTEST='Name of Measurement, Test or Examination'
 CPMRKSTR='Marker String'
 CPORRES='Result or Finding in Original Units'
 CPORRESU='Original Units'
 CPRESTYP='Result Type'
 CPSTRESC='Result or Finding in Standard Format'
 CPSTRESN='Numeric Result/Finding in Standard Units'
 CPSTRESU='Standard Units'
 CPSPEC='Specimen Type'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 CPDTC='Date/Time of Collection'
 CPDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 CPSEQ
 CPREFID :$2.
 CPTESTCD :$5.
 CPTEST :$22.
 CPMRKSTR :$18.
 CPORRES :$4.
 CPORRESU :$13.
 CPRESTYP :$15.
 CPSTRESC :$4.
 CPSTRESN
 CPSTRESU :$1.
 CPSPEC :$5.
 VISITNUM
 EPOCH :$9.
 CPDTC :$10.
 CPDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(CPDTC) and not missing(_refday) then do; CPDY=input(substr(CPDTC,1,10),yymmdd10.)-_refday; if CPDY>=0 then CPDY=CPDY+1; end;else call missing(CPDY);
datalines4;
ABC-001|CP|ABC-001-001|1|S1|LYMLE|Lymphocytes/Leukocytes|CD45+FSC SSC/CD45+|.258|fraction of 1|NUMBER FRACTION|25.8|25.8|%|BLOOD|2|TREATMENT|2024-02-29|1
;;;;
run;
data CV;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 CVSEQ 8
 CVTESTCD $8
 CVTEST $18
 CVORRES $3
 CVSTRESC $1
 CVLOBXFL $1
 VISITNUM 8
 EPOCH $9
 CVDTC $19
 CVDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 CVSEQ='Sequence Number'
 CVTESTCD='Short Name of Cardiovascular Test'
 CVTEST='Name of Cardiovascular Test'
 CVORRES='Result or Finding in Original Units'
 CVSTRESC='Character Result/Finding in Std Format'
 CVLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 CVDTC='Date/Time of Test'
 CVDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 CVSEQ
 CVTESTCD :$8.
 CVTEST :$18.
 CVORRES :$3.
 CVSTRESC :$1.
 CVLOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 CVDTC :$19.
 CVDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(CVDTC) and not missing(_refday) then do; CVDY=input(substr(CVDTC,1,10),yymmdd10.)-_refday; if CVDY>=0 then CVDY=CVDY+1; end;else call missing(CVDY);
datalines4;
ABC-001|CV|ABC-001-001|1|ANEURIND|Aneurysm Indicator|YES|Y|Y|2|SCREENING|2024-02-29T08:59:00|1
;;;;
run;
data DA;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 DASEQ 8
 DATESTCD $7
 DATEST $16
 DAORRES $2
 DAORRESU $6
 DASTRESC $2
 DASTRESN 8
 DASTRESU $6
 VISITNUM 8
 EPOCH $9
 DADTC $10
 DADY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 DASEQ='Sequence Number'
 DATESTCD='Short Name of Accountability Assessment'
 DATEST='Name of Accountability Assessment'
 DAORRES='Result or Finding in Original Units'
 DAORRESU='Original Units'
 DASTRESC='Result or Finding in Standard Format'
 DASTRESN='Numeric Result/Finding in Standard Units'
 DASTRESU='Standard Units'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 DADTC='Date/Time of Collection'
 DADY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 DASEQ
 DATESTCD :$7.
 DATEST :$16.
 DAORRES :$2.
 DAORRESU :$6.
 DASTRESC :$2.
 DASTRESN
 DASTRESU :$6.
 VISITNUM
 EPOCH :$9.
 DADTC :$10.
 DADY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(DADTC) and not missing(_refday) then do; DADY=input(substr(DADTC,1,10),yymmdd10.)-_refday; if DADY>=0 then DADY=DADY+1; end;else call missing(DADY);
datalines4;
ABC-001|DA|ABC-001-001|1|DISPAMT|Dispensed Amount|14|TABLET|14|14|TABLET|2|TREATMENT|2024-02-29|1
;;;;
run;
data DD;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 DDSEQ 8
 DDTESTCD $6
 DDTEST $22
 DDORRES $26
 DDSTRESC $26
 EPOCH $9
 DDDTC $10
 DDDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 DDSEQ='Sequence Number'
 DDTESTCD='Death Detail Assessment Short Name'
 DDTEST='Death Detail Assessment Name'
 DDORRES='Result or Finding as Collected'
 DDSTRESC='Character Result/Finding in Std Format'
 EPOCH='Epoch'
 DDDTC='Date/Time of Collection'
 DDDY='Study Day of Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 DDSEQ
 DDTESTCD :$6.
 DDTEST :$22.
 DDORRES :$26.
 DDSTRESC :$26.
 EPOCH :$9.
 DDDTC :$10.
 DDDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(DDDTC) and not missing(_refday) then do; DDDY=input(substr(DDDTC,1,10),yymmdd10.)-_refday; if DDDY>=0 then DDDY=DDDY+1; end;else call missing(DDDY);
datalines4;
ABC-001|DD|ABC-001-001|1|PRCDTH|Primary Cause of Death|PROGRESSION OF LUNG CANCER|PROGRESSION OF LUNG CANCER|FOLLOW-UP|2024-03-15|16
;;;;
run;
data DS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 DSSEQ 8
 DSTERM $25
 DSDECOD $25
 DSCAT $18
 DSSCAT $19
 EPOCH $9
 DSDTC $19
 DSSTDTC $19
 DSDY 8
 DSSTDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 DSSEQ='Sequence Number'
 DSTERM='Reported Term for the Disposition Event'
 DSDECOD='Standardized Disposition Term'
 DSCAT='Category for Disposition Event'
 DSSCAT='Subcategory for Disposition Event'
 EPOCH='Epoch'
 DSDTC='Date/Time of Collection'
 DSSTDTC='Start Date/Time of Disposition Event'
 DSDY='Study Day of Collection'
 DSSTDY='Study Day of Start of Disposition Event';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 DSSEQ
 DSTERM :$25.
 DSDECOD :$25.
 DSCAT :$18.
 DSSCAT :$19.
 EPOCH :$9.
 DSDTC :$19.
 DSSTDTC :$19.
 DSDY
 DSSTDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(DSDTC) and not missing(_refday) then do; DSDY=input(substr(DSDTC,1,10),yymmdd10.)-_refday; if DSDY>=0 then DSDY=DSDY+1; end;else call missing(DSDY);
if not missing(DSSTDTC) and not missing(_refday) then do; DSSTDY=input(substr(DSSTDTC,1,10),yymmdd10.)-_refday; if DSSTDY>=0 then DSSTDY=DSSTDY+1; end;else call missing(DSSTDY);
datalines4;
ABC-001|DS|ABC-001-001|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00|-9|-9
ABC-001|DS|ABC-001-001|2|RANDOMIZED|RANDOMIZED|PROTOCOL MILESTONE||SCREENING|2024-02-29T08:30:00|2024-02-29T08:30:00|1|1
ABC-001|DS|ABC-001-001|3|DEATH|DEATH|DISPOSITION EVENT|STUDY PARTICIPATION|FOLLOW-UP|2024-03-15T12:00:00|2024-03-15T12:00:00|16|16
ABC-001|DS|ABC-001-002|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00|-9|-9
ABC-001|DS|ABC-001-002|2|RANDOMIZED|RANDOMIZED|PROTOCOL MILESTONE||SCREENING|2024-02-29T08:30:00|2024-02-29T08:30:00|1|1
ABC-001|DS|ABC-001-002|3|COMPLETED|COMPLETED|DISPOSITION EVENT|STUDY PARTICIPATION|FOLLOW-UP|2024-03-28T12:00:00|2024-03-28T12:00:00|29|29
ABC-001|DS|ABC-001-003|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00|-9|-9
ABC-001|DS|ABC-001-003|2|RANDOMIZED|RANDOMIZED|PROTOCOL MILESTONE||SCREENING|2024-02-29T08:30:00|2024-02-29T08:30:00|1|1
ABC-001|DS|ABC-001-003|3|COMPLETED|COMPLETED|DISPOSITION EVENT|STUDY PARTICIPATION|FOLLOW-UP|2024-03-28T12:00:00|2024-03-28T12:00:00|29|29
ABC-001|DS|ABC-001-004|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00|-9|-9
ABC-001|DS|ABC-001-004|2|RANDOMIZED|RANDOMIZED|PROTOCOL MILESTONE||SCREENING|2024-02-29T08:30:00|2024-02-29T08:30:00|1|1
ABC-001|DS|ABC-001-004|3|COMPLETED|COMPLETED|DISPOSITION EVENT|STUDY PARTICIPATION|FOLLOW-UP|2024-03-28T12:00:00|2024-03-28T12:00:00|29|29
ABC-001|DS|ABC-001-007|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00||
ABC-001|DS|ABC-001-007|2|SCREEN FAILURE|SCREEN FAILURE|DISPOSITION EVENT|STUDY PARTICIPATION|SCREENING|2024-02-23T12:00:00|2024-02-23T12:00:00||
ABC-001|DS|ABC-001-008|1|INFORMED CONSENT OBTAINED|INFORMED CONSENT OBTAINED|PROTOCOL MILESTONE||SCREENING|2024-02-20T09:00:00|2024-02-20T09:00:00||
ABC-001|DS|ABC-001-008|2|SCREEN FAILURE|SCREEN FAILURE|DISPOSITION EVENT|STUDY PARTICIPATION|SCREENING|2024-02-23T12:00:00|2024-02-23T12:00:00||
;;;;
run;
data DV;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 DVSEQ 8
 DVTERM $34
 DVDECOD $13
 DVCAT $9
 EPOCH $9
 DVSTDTC $19
 DVENDTC $19
 DVSTDY 8
 DVENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 DVSEQ='Sequence Number'
 DVTERM='Protocol Deviation Term'
 DVDECOD='Protocol Deviation Coded Term'
 DVCAT='Category for Protocol Deviation'
 EPOCH='Epoch'
 DVSTDTC='Start Date/Time of Deviation'
 DVENDTC='End Date/Time of Deviation'
 DVSTDY='Study Day of Start of Deviation Event'
 DVENDY='Study Day of End of Deviation Event';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 DVSEQ
 DVTERM :$34.
 DVDECOD :$13.
 DVCAT :$9.
 EPOCH :$9.
 DVSTDTC :$19.
 DVENDTC :$19.
 DVSTDY
 DVENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(DVSTDTC) and not missing(_refday) then do; DVSTDY=input(substr(DVSTDTC,1,10),yymmdd10.)-_refday; if DVSTDY>=0 then DVSTDY=DVSTDY+1; end;else call missing(DVSTDY);
if not missing(DVENDTC) and not missing(_refday) then do; DVENDY=input(substr(DVENDTC,1,10),yymmdd10.)-_refday; if DVENDY>=0 then DVENDY=DVENDY+1; end;else call missing(DVENDY);
datalines4;
ABC-001|DV|ABC-001-004|1|DAY 8 DISPENSING CHECK SIGNED LATE|DOCUMENTATION|PROCEDURE|TREATMENT|2024-03-07T10:00:00|2024-03-07T11:00:00|8|8
;;;;
run;
data EC;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 ECSEQ 8
 ECTRT $7
 ECMOOD $9
 ECPRESP $1
 ECOCCUR $1
 ECDOSE 8
 ECDOSU $6
 ECDOSFRM $6
 ECDOSFRQ $2
 ECROUTE $4
 EPOCH $9
 ECSTDTC $19
 ECENDTC $19
 ECSTDY 8
 ECENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 ECSEQ='Sequence Number'
 ECTRT='Name of Treatment'
 ECMOOD='Mood'
 ECPRESP='Pre-Specified'
 ECOCCUR='Occurrence'
 ECDOSE='Dose'
 ECDOSU='Dose Units'
 ECDOSFRM='Dose Form'
 ECDOSFRQ='Dosing Frequency per Interval'
 ECROUTE='Route of Administration'
 EPOCH='Epoch'
 ECSTDTC='Start Date/Time of Treatment'
 ECENDTC='End Date/Time of Treatment'
 ECSTDY='Study Day of Start of Treatment'
 ECENDY='Study Day of End of Treatment';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 ECSEQ
 ECTRT :$7.
 ECMOOD :$9.
 ECPRESP :$1.
 ECOCCUR :$1.
 ECDOSE
 ECDOSU :$6.
 ECDOSFRM :$6.
 ECDOSFRQ :$2.
 ECROUTE :$4.
 EPOCH :$9.
 ECSTDTC :$19.
 ECENDTC :$19.
 ECSTDY
 ECENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(ECSTDTC) and not missing(_refday) then do; ECSTDY=input(substr(ECSTDTC,1,10),yymmdd10.)-_refday; if ECSTDY>=0 then ECSTDY=ECSTDY+1; end;else call missing(ECSTDY);
if not missing(ECENDTC) and not missing(_refday) then do; ECENDY=input(substr(ECENDTC,1,10),yymmdd10.)-_refday; if ECENDY>=0 then ECENDY=ECENDY+1; end;else call missing(ECENDY);
datalines4;
ABC-001|EC|ABC-001-001|1|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EC|ABC-001-001|2|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EC|ABC-001-001|3|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EC|ABC-001-001|4|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EC|ABC-001-001|5|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EC|ABC-001-001|6|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EC|ABC-001-001|7|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EC|ABC-001-001|8|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EC|ABC-001-001|9|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EC|ABC-001-001|10|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EC|ABC-001-001|11|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EC|ABC-001-001|12|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EC|ABC-001-001|13|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EC|ABC-001-001|14|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EC|ABC-001-002|1|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EC|ABC-001-002|2|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EC|ABC-001-002|3|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EC|ABC-001-002|4|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EC|ABC-001-002|5|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EC|ABC-001-002|6|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EC|ABC-001-002|7|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EC|ABC-001-002|8|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EC|ABC-001-002|9|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EC|ABC-001-002|10|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EC|ABC-001-002|11|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EC|ABC-001-002|12|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EC|ABC-001-002|13|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EC|ABC-001-002|14|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EC|ABC-001-003|1|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EC|ABC-001-003|2|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EC|ABC-001-003|3|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EC|ABC-001-003|4|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EC|ABC-001-003|5|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EC|ABC-001-003|6|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EC|ABC-001-003|7|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EC|ABC-001-003|8|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EC|ABC-001-003|9|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EC|ABC-001-003|10|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EC|ABC-001-003|11|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EC|ABC-001-003|12|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EC|ABC-001-003|13|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EC|ABC-001-003|14|DRUG A|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EC|ABC-001-004|1|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EC|ABC-001-004|2|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EC|ABC-001-004|3|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EC|ABC-001-004|4|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EC|ABC-001-004|5|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EC|ABC-001-004|6|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EC|ABC-001-004|7|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EC|ABC-001-004|8|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EC|ABC-001-004|9|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EC|ABC-001-004|10|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EC|ABC-001-004|11|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EC|ABC-001-004|12|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EC|ABC-001-004|13|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EC|ABC-001-004|14|PLACEBO|PERFORMED|Y|Y|1|TABLET|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
;;;;
run;
data EG;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 EGSEQ 8
 EGTESTCD $6
 EGTEST $24
 EGORRES $3
 EGORRESU $1
 EGSTRESC $3
 EGSTRESN 8
 EGSTRESU $2
 EGLOBXFL $1
 EGDRVFL $1
 VISITNUM 8
 EPOCH $9
 EGDTC $19
 EGDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 EGSEQ='Sequence Number'
 EGTESTCD='ECG Test or Examination Short Name'
 EGTEST='ECG Test or Examination Name'
 EGORRES='Result or Finding in Original Units'
 EGORRESU='Original Units'
 EGSTRESC='Character Result/Finding in Std Format'
 EGSTRESN='Numeric Result/Finding in Standard Units'
 EGSTRESU='Standard Units'
 EGLOBXFL='Last Observation Before Exposure Flag'
 EGDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 EGDTC='Date/Time of ECG'
 EGDY='Study Day of ECG';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 EGSEQ
 EGTESTCD :$6.
 EGTEST :$24.
 EGORRES :$3.
 EGORRESU :$1.
 EGSTRESC :$3.
 EGSTRESN
 EGSTRESU :$2.
 EGLOBXFL :$1.
 EGDRVFL :$1.
 VISITNUM
 EPOCH :$9.
 EGDTC :$19.
 EGDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(EGDTC) and not missing(_refday) then do; EGDY=input(substr(EGDTC,1,10),yymmdd10.)-_refday; if EGDY>=0 then EGDY=EGDY+1; end;else call missing(EGDY);
datalines4;
ABC-001|EG|ABC-001-001|1|PRAG|PR Interval, Aggregate|.15|s|150|150|ms|Y||2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-001|2|QTCFAG|QTcF Interval, Aggregate|||400|400|ms|Y|Y|2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-002|1|PRAG|PR Interval, Aggregate|.15|s|150|150|ms|Y||2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-002|2|QTCFAG|QTcF Interval, Aggregate|||400|400|ms|Y|Y|2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-003|1|PRAG|PR Interval, Aggregate|.15|s|150|150|ms|Y||2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-003|2|QTCFAG|QTcF Interval, Aggregate|||400|400|ms|Y|Y|2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-004|1|PRAG|PR Interval, Aggregate|.15|s|150|150|ms|Y||2|SCREENING|2024-02-29T08:00:00|1
ABC-001|EG|ABC-001-004|2|QTCFAG|QTcF Interval, Aggregate|||400|400|ms|Y|Y|2|SCREENING|2024-02-29T08:00:00|1
;;;;
run;
data EX;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 EXSEQ 8
 EXTRT $7
 EXDOSE 8
 EXDOSU $2
 EXDOSFRM $6
 EXDOSFRQ $2
 EXROUTE $4
 EPOCH $9
 EXSTDTC $19
 EXENDTC $19
 EXSTDY 8
 EXENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 EXSEQ='Sequence Number'
 EXTRT='Name of Treatment'
 EXDOSE='Dose'
 EXDOSU='Dose Units'
 EXDOSFRM='Dose Form'
 EXDOSFRQ='Dosing Frequency per Interval'
 EXROUTE='Route of Administration'
 EPOCH='Epoch'
 EXSTDTC='Start Date/Time of Treatment'
 EXENDTC='End Date/Time of Treatment'
 EXSTDY='Study Day of Start of Treatment'
 EXENDY='Study Day of End of Treatment';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 EXSEQ
 EXTRT :$7.
 EXDOSE
 EXDOSU :$2.
 EXDOSFRM :$6.
 EXDOSFRQ :$2.
 EXROUTE :$4.
 EPOCH :$9.
 EXSTDTC :$19.
 EXENDTC :$19.
 EXSTDY
 EXENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(EXSTDTC) and not missing(_refday) then do; EXSTDY=input(substr(EXSTDTC,1,10),yymmdd10.)-_refday; if EXSTDY>=0 then EXSTDY=EXSTDY+1; end;else call missing(EXSTDY);
if not missing(EXENDTC) and not missing(_refday) then do; EXENDY=input(substr(EXENDTC,1,10),yymmdd10.)-_refday; if EXENDY>=0 then EXENDY=EXENDY+1; end;else call missing(EXENDY);
datalines4;
ABC-001|EX|ABC-001-001|1|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EX|ABC-001-001|2|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EX|ABC-001-001|3|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EX|ABC-001-001|4|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EX|ABC-001-001|5|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EX|ABC-001-001|6|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EX|ABC-001-001|7|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EX|ABC-001-001|8|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EX|ABC-001-001|9|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EX|ABC-001-001|10|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EX|ABC-001-001|11|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EX|ABC-001-001|12|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EX|ABC-001-001|13|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EX|ABC-001-001|14|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EX|ABC-001-002|1|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EX|ABC-001-002|2|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EX|ABC-001-002|3|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EX|ABC-001-002|4|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EX|ABC-001-002|5|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EX|ABC-001-002|6|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EX|ABC-001-002|7|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EX|ABC-001-002|8|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EX|ABC-001-002|9|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EX|ABC-001-002|10|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EX|ABC-001-002|11|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EX|ABC-001-002|12|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EX|ABC-001-002|13|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EX|ABC-001-002|14|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EX|ABC-001-003|1|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EX|ABC-001-003|2|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EX|ABC-001-003|3|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EX|ABC-001-003|4|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EX|ABC-001-003|5|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EX|ABC-001-003|6|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EX|ABC-001-003|7|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EX|ABC-001-003|8|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EX|ABC-001-003|9|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EX|ABC-001-003|10|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EX|ABC-001-003|11|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EX|ABC-001-003|12|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EX|ABC-001-003|13|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EX|ABC-001-003|14|DRUG A|250|mg|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
ABC-001|EX|ABC-001-004|1|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-02-29T09:00:00|2024-02-29T09:00:00|1|1
ABC-001|EX|ABC-001-004|2|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-01T09:00:00|2024-03-01T09:00:00|2|2
ABC-001|EX|ABC-001-004|3|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-02T09:00:00|2024-03-02T09:00:00|3|3
ABC-001|EX|ABC-001-004|4|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-03T09:00:00|2024-03-03T09:00:00|4|4
ABC-001|EX|ABC-001-004|5|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-04T09:00:00|2024-03-04T09:00:00|5|5
ABC-001|EX|ABC-001-004|6|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-05T09:00:00|2024-03-05T09:00:00|6|6
ABC-001|EX|ABC-001-004|7|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-06T09:00:00|2024-03-06T09:00:00|7|7
ABC-001|EX|ABC-001-004|8|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-07T09:00:00|2024-03-07T09:00:00|8|8
ABC-001|EX|ABC-001-004|9|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-08T09:00:00|2024-03-08T09:00:00|9|9
ABC-001|EX|ABC-001-004|10|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-09T09:00:00|2024-03-09T09:00:00|10|10
ABC-001|EX|ABC-001-004|11|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-10T09:00:00|2024-03-10T09:00:00|11|11
ABC-001|EX|ABC-001-004|12|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-11T09:00:00|2024-03-11T09:00:00|12|12
ABC-001|EX|ABC-001-004|13|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-12T09:00:00|2024-03-12T09:00:00|13|13
ABC-001|EX|ABC-001-004|14|PLACEBO|0|mg|TABLET|QD|ORAL|TREATMENT|2024-03-13T09:00:00|2024-03-13T09:00:00|14|14
;;;;
run;
data FA;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 FASEQ 8
 FATESTCD $8
 FATEST $8
 FAOBJ $8
 FAORRES $1
 FAORRESU $2
 FASTRESC $2
 FASTRESN 8
 FASTRESU $2
 VISITNUM 8
 EPOCH $9
 FADTC $10
 FADY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 FASEQ='Sequence Number'
 FATESTCD='Findings About Test Short Name'
 FATEST='Findings About Test Name'
 FAOBJ='Object of the Observation'
 FAORRES='Result or Finding in Original Units'
 FAORRESU='Original Units'
 FASTRESC='Character Result/Finding in Std Format'
 FASTRESN='Numeric Result/Finding in Standard Units'
 FASTRESU='Standard Units'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 FADTC='Date/Time of Collection'
 FADY='Study Day of Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 FASEQ
 FATESTCD :$8.
 FATEST :$8.
 FAOBJ :$8.
 FAORRES :$1.
 FAORRESU :$2.
 FASTRESC :$2.
 FASTRESN
 FASTRESU :$2.
 VISITNUM
 EPOCH :$9.
 FADTC :$10.
 FADY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(FADTC) and not missing(_refday) then do; FADY=input(substr(FADTC,1,10),yymmdd10.)-_refday; if FADY>=0 then FADY=FADY+1; end;else call missing(FADY);
datalines4;
ABC-001|FA|ABC-001-001|1|DIAMETER|Diameter|SWELLING|2|cm|20|20|mm|2|TREATMENT|2024-02-29|1
;;;;
run;
data FT;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 FTSEQ 8
 FTTESTCD $8
 FTTEST $36
 FTCAT $5
 FTORRES $3
 FTORRESU $1
 FTSTRESC $3
 FTSTRESN 8
 FTSTRESU $1
 FTLOBXFL $1
 FTREPNUM 8
 VISITNUM 8
 EPOCH $9
 FTDTC $19
 FTDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 FTSEQ='Sequence Number'
 FTTESTCD='Short Name of Test'
 FTTEST='Name of Test'
 FTCAT='Category'
 FTORRES='Result or Finding in Original Units'
 FTORRESU='Original Units'
 FTSTRESC='Result or Finding in Standard Format'
 FTSTRESN='Numeric Result/Finding in Standard Units'
 FTSTRESU='Standard Units'
 FTLOBXFL='Last Observation Before Exposure Flag'
 FTREPNUM='Repetition Number'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 FTDTC='Date/Time of Test'
 FTDY='Study Day of Test';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 FTSEQ
 FTTESTCD :$8.
 FTTEST :$36.
 FTCAT :$5.
 FTORRES :$3.
 FTORRESU :$1.
 FTSTRESC :$3.
 FTSTRESN
 FTSTRESU :$1.
 FTLOBXFL :$1.
 FTREPNUM
 VISITNUM
 EPOCH :$9.
 FTDTC :$19.
 FTDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(FTDTC) and not missing(_refday) then do; FTDY=input(substr(FTDTC,1,10),yymmdd10.)-_refday; if FTDY>=0 then FTDY=FTDY+1; end;else call missing(FTDY);
datalines4;
ABC-001|FT|ABC-001-001|1|T25FW101|T25FW1-Time to Complete 25-Foot Walk|T25FW|5.2|s|5.2|5.2|s|Y|1|1|SCREENING|2024-02-28|-1
ABC-001|FT|ABC-001-001|2|T25FW101|T25FW1-Time to Complete 25-Foot Walk|T25FW|5.2|s|5.2|5.2|s||2|2|TREATMENT|2024-02-29T11:00:00|1
;;;;
run;
data GF;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 GFSEQ 8
 GFREFID $2
 GFTESTCD $3
 GFTEST $27
 GFORRES $2
 GFSTRESC $2
 GFSTRESN 8
 GFSPEC $3
 GFMETHOD $10
 VISITNUM 8
 EPOCH $9
 GFDTC $10
 GFDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 GFSEQ='Sequence Number'
 GFREFID='Reference ID'
 GFTESTCD='Short Name of Genomic Measurement'
 GFTEST='Name of Genomic Measurement'
 GFORRES='Result or Finding in Original Units'
 GFSTRESC='Result or Finding in Standard Format'
 GFSTRESN='Numeric Result/Finding in Standard Units'
 GFSPEC='Specimen Material Type'
 GFMETHOD='Method of Test or Examination'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 GFDTC='Date/Time of Specimen Collection'
 GFDY='Study Day of Specimen Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 GFSEQ
 GFREFID :$2.
 GFTESTCD :$3.
 GFTEST :$27.
 GFORRES :$2.
 GFSTRESC :$2.
 GFSTRESN
 GFSPEC :$3.
 GFMETHOD :$10.
 VISITNUM
 EPOCH :$9.
 GFDTC :$10.
 GFDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(GFDTC) and not missing(_refday) then do; GFDY=input(substr(GFDTC,1,10),yymmdd10.)-_refday; if GFDY>=0 then GFDY=GFDY+1; end;else call missing(GFDY);
datalines4;
ABC-001|GF|ABC-001-001|1|S1|SNV|Single Nucleotide Variation|.5|.5|0.5|DNA|SEQUENCING|2|TREATMENT|2024-02-29|1
;;;;
run;
data HO;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 HOSEQ 8
 HOTERM $8
 HOCAT $9
 EPOCH $9
 HOSTDTC $10
 HOENDTC $10
 HOSTDY 8
 HOENDY 8
 HODUR $3;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 HOSEQ='Sequence Number'
 HOTERM='Healthcare Encounter Term'
 HOCAT='Category for Healthcare Encounter'
 EPOCH='Epoch'
 HOSTDTC='Start Date/Time of Healthcare Encounter'
 HOENDTC='End Date/Time of Healthcare Encounter'
 HOSTDY='Study Day of Start of Encounter'
 HOENDY='Study Day of End of Healthcare Encounter'
 HODUR='Duration of Healthcare Encounter';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 HOSEQ
 HOTERM :$8.
 HOCAT :$9.
 EPOCH :$9.
 HOSTDTC :$10.
 HOENDTC :$10.
 HOSTDY
 HOENDY
 HODUR :$3.;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(HOSTDTC) and not missing(_refday) then do; HOSTDY=input(substr(HOSTDTC,1,10),yymmdd10.)-_refday; if HOSTDY>=0 then HOSTDY=HOSTDY+1; end;else call missing(HOSTDY);
if not missing(HOENDTC) and not missing(_refday) then do; HOENDY=input(substr(HOENDTC,1,10),yymmdd10.)-_refday; if HOENDY>=0 then HOENDY=HOENDY+1; end;else call missing(HOENDY);
datalines4;
ABC-001|HO|ABC-001-001|1|HOSPITAL|INPATIENT|TREATMENT|2024-02-29|2024-03-01|1|2|
ABC-001|HO|ABC-001-001|2|HOSPITAL|INPATIENT|TREATMENT|2024-03-07|2024-03-12|8|13|P5D
;;;;
run;
data IE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 IESEQ 8
 IETESTCD $6
 IETEST $21
 IECAT $9
 IEORRES $1
 IESTRESC $1
 VISITNUM 8
 VISIT $9
 VISITDY 8
 EPOCH $9
 IEDTC $19
 IEDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IESEQ='Sequence Number'
 IETESTCD='Inclusion/Exclusion Criterion Short Name'
 IETEST='Inclusion/Exclusion Criterion'
 IECAT='Inclusion/Exclusion Category'
 IEORRES='I/E Criterion Original Result'
 IESTRESC='I/E Criterion Result in Std Format'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 VISITDY='Planned Study Day of Visit'
 EPOCH='Epoch'
 IEDTC='Date/Time of Collection'
 IEDY='Study Day of Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 IESEQ
 IETESTCD :$6.
 IETEST :$21.
 IECAT :$9.
 IEORRES :$1.
 IESTRESC :$1.
 VISITNUM
 VISIT :$9.
 VISITDY
 EPOCH :$9.
 IEDTC :$19.
 IEDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(IEDTC) and not missing(_refday) then do; IEDY=input(substr(IEDTC,1,10),yymmdd10.)-_refday; if IEDY>=0 then IEDY=IEDY+1; end;else call missing(IEDY);
datalines4;
ABC-001|IE|ABC-001-007|1|INCL01|Confirmed lung cancer|INCLUSION|N|N|1|SCREENING|-9|SCREENING|2024-02-23T10:00:00|
ABC-001|IE|ABC-001-008|1|INCL01|Confirmed lung cancer|INCLUSION|N|N|1|SCREENING|-9|SCREENING|2024-02-23T10:00:00|
;;;;
run;
data IS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 ISSEQ 8
 ISTESTCD $7
 ISTEST $25
 ISTSTOPO $22
 ISORRES $2
 ISORRESU $5
 ISORNRLO $1
 ISORNRHI $2
 ISSTRESC $2
 ISSTRESN 8
 ISSTRESU $5
 ISSTNRLO 8
 ISSTNRHI 8
 ISNRIND $6
 ISLLOQ 8
 VISITNUM 8
 EPOCH $9
 ISDTC $19
 ISDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 ISSEQ='Sequence Number'
 ISTESTCD='Immunogenicity Test/Exam Short Name'
 ISTEST='Immunogenicity Test or Examination Name'
 ISTSTOPO='Test Operational Objective'
 ISORRES='Results or Findings in Original Units'
 ISORRESU='Original Units'
 ISORNRLO='Reference Range Lower Limit in Orig Unit'
 ISORNRHI='Reference Range Upper Limit in Orig Unit'
 ISSTRESC='Character Result/Finding in Std Format'
 ISSTRESN='Numeric Results/Findings in Std. Units'
 ISSTRESU='Standard Units'
 ISSTNRLO='Reference Range Lower Limit-Std Units'
 ISSTNRHI='Reference Range Upper Limit-Std Units'
 ISNRIND='Reference Range Indicator'
 ISLLOQ='Lower Limit of Quantitation'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 ISDTC='Date/Time of Collection'
 ISDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 ISSEQ
 ISTESTCD :$7.
 ISTEST :$25.
 ISTSTOPO :$22.
 ISORRES :$2.
 ISORRESU :$5.
 ISORNRLO :$1.
 ISORNRHI :$2.
 ISSTRESC :$2.
 ISSTRESN
 ISSTRESU :$5.
 ISSTNRLO
 ISSTNRHI
 ISNRIND :$6.
 ISLLOQ
 VISITNUM
 EPOCH :$9.
 ISDTC :$19.
 ISDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(ISDTC) and not missing(_refday) then do; ISDY=input(substr(ISDTC,1,10),yymmdd10.)-_refday; if ISDY>=0 then ISDY=ISDY+1; end;else call missing(ISDY);
datalines4;
ABC-001|IS|ABC-001-001|1|ADA_BAB|Binding Antidrug Antibody|OVERALL SUBJECT STATUS|25|titer|1|50|25|25|titer|1|50|NORMAL|1|2|TREATMENT|2024-02-29T10:00:00|1
;;;;
run;
data LB;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 LBSEQ 8
 LBTESTCD $4
 LBTEST $7
 LBCAT $9
 LBORRES $3
 LBORRESU $6
 LBORNRLO $1
 LBORNRHI $1
 LBSTRESC $3
 LBSTRESN 8
 LBSTRESU $6
 LBSTNRLO 8
 LBSTNRHI 8
 LBNRIND $6
 LBSPEC $5
 LBLOBXFL $1
 VISITNUM 8
 EPOCH $9
 LBDTC $19
 LBDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 LBSEQ='Sequence Number'
 LBTESTCD='Lab Test or Examination Short Name'
 LBTEST='Lab Test or Examination Name'
 LBCAT='Category for Lab Test'
 LBORRES='Result or Finding in Original Units'
 LBORRESU='Original Units'
 LBORNRLO='Reference Range Lower Limit in Orig Unit'
 LBORNRHI='Reference Range Upper Limit in Orig Unit'
 LBSTRESC='Character Result/Finding in Std Format'
 LBSTRESN='Numeric Result/Finding in Standard Units'
 LBSTRESU='Standard Units'
 LBSTNRLO='Reference Range Lower Limit-Std Units'
 LBSTNRHI='Reference Range Upper Limit-Std Units'
 LBNRIND='Reference Range Indicator'
 LBSPEC='Specimen Type'
 LBLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 LBDTC='Date/Time of Specimen Collection'
 LBDY='Study Day of Specimen Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 LBSEQ
 LBTESTCD :$4.
 LBTEST :$7.
 LBCAT :$9.
 LBORRES :$3.
 LBORRESU :$6.
 LBORNRLO :$1.
 LBORNRHI :$1.
 LBSTRESC :$3.
 LBSTRESN
 LBSTRESU :$6.
 LBSTNRLO
 LBSTNRHI
 LBNRIND :$6.
 LBSPEC :$5.
 LBLOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 LBDTC :$19.
 LBDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(LBDTC) and not missing(_refday) then do; LBDY=input(substr(LBDTC,1,10),yymmdd10.)-_refday; if LBDY>=0 then LBDY=LBDY+1; end;else call missing(LBDY);
datalines4;
ABC-001|LB|ABC-001-001|1|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM|Y|1|SCREENING|2024-02-28|-1
ABC-001|LB|ABC-001-001|2|GLUC|Glucose|CHEMISTRY|3.5|mmol/L|4|6|3.5|3.5|mmol/L|4|6|LOW|SERUM||2|TREATMENT|2024-02-29T10:00:00|1
ABC-001|LB|ABC-001-001|3|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||3|TREATMENT|2024-03-07T10:00:00|8
ABC-001|LB|ABC-001-001|4|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|LB|ABC-001-002|1|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM|Y|1|SCREENING|2024-02-28|-1
ABC-001|LB|ABC-001-002|2|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||2|TREATMENT|2024-02-29T10:00:00|1
ABC-001|LB|ABC-001-002|3|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||3|TREATMENT|2024-03-07T10:00:00|8
ABC-001|LB|ABC-001-002|4|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|LB|ABC-001-002|5|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|LB|ABC-001-003|1|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM|Y|1|SCREENING|2024-02-28|-1
ABC-001|LB|ABC-001-003|2|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||2|TREATMENT|2024-02-29T10:00:00|1
ABC-001|LB|ABC-001-003|3|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||3|TREATMENT|2024-03-07T10:00:00|8
ABC-001|LB|ABC-001-003|4|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|LB|ABC-001-003|5|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|LB|ABC-001-004|1|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM|Y|1|SCREENING|2024-02-28|-1
ABC-001|LB|ABC-001-004|2|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||2|TREATMENT|2024-02-29T10:00:00|1
ABC-001|LB|ABC-001-004|3|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||3|TREATMENT|2024-03-07T10:00:00|8
ABC-001|LB|ABC-001-004|4|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|LB|ABC-001-004|5|GLUC|Glucose|CHEMISTRY|5|mmol/L|4|6|5|5|mmol/L|4|6|NORMAL|SERUM||5|FOLLOW-UP|2024-03-28T10:00:00|29
;;;;
run;
data MB;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MBSEQ 8
 MBTESTCD $6
 MBTEST $19
 MBTSTDTL $10
 MBORRES $11
 MBSTRESC $8
 MBMETHOD $10
 VISITNUM 8
 EPOCH $9
 MBDTC $10
 MBDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MBSEQ='Sequence Number'
 MBTESTCD='Microbiology Test or Finding Short Name'
 MBTEST='Microbiology Test or Finding Name'
 MBTSTDTL='Measurement, Test or Examination Detail'
 MBORRES='Result or Finding in Original Units'
 MBSTRESC='Result or Finding in Standard Format'
 MBMETHOD='Method of Test or Examination'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 MBDTC='Date/Time of Collection'
 MBDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MBSEQ
 MBTESTCD :$6.
 MBTEST :$19.
 MBTSTDTL :$10.
 MBORRES :$11.
 MBSTRESC :$8.
 MBMETHOD :$10.
 VISITNUM
 EPOCH :$9.
 MBDTC :$10.
 MBDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MBDTC) and not missing(_refday) then do; MBDY=input(substr(MBDTC,1,10),yymmdd10.)-_refday; if MBDY>=0 then MBDY=MBDY+1; end;else call missing(MBDY);
datalines4;
ABC-001|MB|ABC-001-001|1|GMNCOC|Gram Negative Cocci|CELL COUNT|+3 MODERATE|MODERATE|GRAM STAIN|2|TREATMENT|2024-02-29|1
;;;;
run;
data MH;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MHSEQ 8
 MHTERM $24
 MHPRESP $1
 MHOCCUR $1
 EPOCH $9
 MHDTC $10
 MHSTDTC $10
 MHDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MHSEQ='Sequence Number'
 MHTERM='Reported Term for the Medical History'
 MHPRESP='Medical History Event Pre-Specified'
 MHOCCUR='Medical History Occurrence'
 EPOCH='Epoch'
 MHDTC='Date/Time of History Collection'
 MHSTDTC='Start Date/Time of Medical History Event'
 MHDY='Study Day of History Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MHSEQ
 MHTERM :$24.
 MHPRESP :$1.
 MHOCCUR :$1.
 EPOCH :$9.
 MHDTC :$10.
 MHSTDTC :$10.
 MHDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MHDTC) and not missing(_refday) then do; MHDY=input(substr(MHDTC,1,10),yymmdd10.)-_refday; if MHDY>=0 then MHDY=MHDY+1; end;else call missing(MHDY);
datalines4;
ABC-001|MH|ABC-001-001|1|TYPE 2 DIABETES MELLITUS|Y|Y|SCREENING|2024-02-28|2024-02-28|-1
;;;;
run;
data MI;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MISEQ 8
 MITESTCD $6
 MITEST $14
 MITSTDTL $29
 MIORRES $2
 MIORRESU $1
 MISTRESC $3
 MISTRESN 8
 MISTRESU $1
 MISPEC $6
 MISPCCND $6
 MILOBXFL $1
 MIDRVFL $1
 VISITNUM 8
 EPOCH $9
 MIDTC $10
 MIDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MISEQ='Sequence Number'
 MITESTCD='Microscopic Examination Short Name'
 MITEST='Microscopic Examination Name'
 MITSTDTL='Microscopic Examination Detail'
 MIORRES='Result or Finding in Original Units'
 MIORRESU='Original Units'
 MISTRESC='Character Result/Finding in Std Format'
 MISTRESN='Numeric Result/Finding in Standard Units'
 MISTRESU='Standard Units'
 MISPEC='Specimen Material Type'
 MISPCCND='Specimen Condition'
 MILOBXFL='Last Observation Before Exposure Flag'
 MIDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 MIDTC='Date/Time of Specimen Collection'
 MIDY='Study Day of Specimen Collection';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MISEQ
 MITESTCD :$6.
 MITEST :$14.
 MITSTDTL :$29.
 MIORRES :$2.
 MIORRESU :$1.
 MISTRESC :$3.
 MISTRESN
 MISTRESU :$1.
 MISPEC :$6.
 MISPCCND :$6.
 MILOBXFL :$1.
 MIDRVFL :$1.
 VISITNUM
 EPOCH :$9.
 MIDTC :$10.
 MIDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MIDTC) and not missing(_refday) then do; MIDY=input(substr(MIDTC,1,10),yymmdd10.)-_refday; if MIDY>=0 then MIDY=MIDY+1; end;else call missing(MIDY);
/* One H-score group in ABC-001. The flag stays in WORK for QC only. */
retain _score _pct _mask 0;
select (strip(mitstdtl));
 when ('H SCORE STAINING INTENSITY 0') _weight=0;
 when ('H SCORE STAINING INTENSITY 1+') _weight=1;
 when ('H SCORE STAINING INTENSITY 2+') _weight=2;
 when ('H SCORE STAINING INTENSITY 3+') _weight=3;
 when ('H SCORE TOTAL SCORE') do;
  if _mask ne 15 or _pct ne 100 or not missing(miorres) then abort cancel;
  mistresn=_score;mistresc=strip(put(_score,best.));midrvfl='Y';
  call missing(mistresu);_score=0;_pct=0;_mask=0;
 end;
 otherwise abort cancel;
end;
if not missing(_weight) then do;
 if missing(mistresn) or mistresn<0 or mistresn>100 or band(_mask,2**_weight) then abort cancel;
 _mask=bor(_mask,2**_weight);_pct+mistresn;_score+_weight*mistresn;
end;
drop _score _pct _mask _weight;
datalines4;
ABC-001|MI|ABC-001-001|1|NKX2_1|NK2 Homeobox 1|H SCORE STAINING INTENSITY 0|10|%|10|10|%|TISSUE|FROZEN|Y||1|SCREENING|2024-02-28|-1
ABC-001|MI|ABC-001-001|2|NKX2_1|NK2 Homeobox 1|H SCORE STAINING INTENSITY 1+|20|%|20|20|%|TISSUE|FROZEN|Y||1|SCREENING|2024-02-28|-1
ABC-001|MI|ABC-001-001|3|NKX2_1|NK2 Homeobox 1|H SCORE STAINING INTENSITY 2+|40|%|40|40|%|TISSUE|FROZEN|Y||1|SCREENING|2024-02-28|-1
ABC-001|MI|ABC-001-001|4|NKX2_1|NK2 Homeobox 1|H SCORE STAINING INTENSITY 3+|30|%|30|30|%|TISSUE|FROZEN|Y||1|SCREENING|2024-02-28|-1
ABC-001|MI|ABC-001-001|5|NKX2_1|NK2 Homeobox 1|H SCORE TOTAL SCORE|||190|190||TISSUE|FROZEN|Y|Y|1|SCREENING|2024-02-28|-1
;;;;
run;
data MK;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MKSEQ 8
 MKTESTCD $8
 MKTEST $22
 MKORRES $6
 MKSTRESC $1
 MKSTRESN 8
 MKLOC $4
 MKLOBXFL $1
 VISITNUM 8
 EPOCH $9
 MKDTC $10
 MKDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MKSEQ='Sequence Number'
 MKTESTCD='Short Name of Musculoskeletal Test'
 MKTEST='Name of Musculoskeletal Test'
 MKORRES='Result or Finding in Original Units'
 MKSTRESC='Character Result/Finding in Std Format'
 MKSTRESN='Numeric Result/Finding in Standard Units'
 MKLOC='Location Used for the Measurement'
 MKLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 MKDTC='Date/Time of Collection'
 MKDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MKSEQ
 MKTESTCD :$8.
 MKTEST :$22.
 MKORRES :$6.
 MKSTRESC :$1.
 MKSTRESN
 MKLOC :$4.
 MKLOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 MKDTC :$10.
 MKDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MKDTC) and not missing(_refday) then do; MKDY=input(substr(MKDTC,1,10),yymmdd10.)-_refday; if MKDY>=0 then MKDY=MKDY+1; end;else call missing(MKDY);
datalines4;
ABC-001|MK|ABC-001-001|1|SGJSNSCR|Sharp/Genant JSN Score|NORMAL|0|0|HAND|Y|1|SCREENING|2024-02-28|-1
;;;;
run;
data ML;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MLSEQ 8
 MLTRT $9
 MLDOSE 8
 EPOCH $9
 MLDTC $19
 MLSTDTC $19
 MLENDTC $16
 MLDY 8
 MLSTDY 8
 MLENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MLSEQ='Sequence Number'
 MLTRT='Name of Meal'
 MLDOSE='Dose'
 EPOCH='Epoch'
 MLDTC='Date/Time of Collection'
 MLSTDTC='Start Date/Time of Meal'
 MLENDTC='End Date/Time of Meal'
 MLDY='Study Day of Visit/Collection/Exam'
 MLSTDY='Study Day of Start of Meal'
 MLENDY='Study Day of End of Meal';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MLSEQ
 MLTRT :$9.
 MLDOSE
 EPOCH :$9.
 MLDTC :$19.
 MLSTDTC :$19.
 MLENDTC :$16.
 MLDY
 MLSTDY
 MLENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MLDTC) and not missing(_refday) then do; MLDY=input(substr(MLDTC,1,10),yymmdd10.)-_refday; if MLDY>=0 then MLDY=MLDY+1; end;else call missing(MLDY);
if not missing(MLSTDTC) and not missing(_refday) then do; MLSTDY=input(substr(MLSTDTC,1,10),yymmdd10.)-_refday; if MLSTDY>=0 then MLSTDY=MLSTDY+1; end;else call missing(MLSTDY);
if not missing(MLENDTC) and not missing(_refday) then do; MLENDY=input(substr(MLENDTC,1,10),yymmdd10.)-_refday; if MLENDY>=0 then MLENDY=MLENDY+1; end;else call missing(MLENDY);
datalines4;
ABC-001|ML|ABC-001-001|1|BREAKFAST|1|SCREENING|2024-02-29T08:15:00|2024-02-29T08:15:00|2024-02-29T09:00|1|1|1
;;;;
run;
data MS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 MSSEQ 8
 MSTESTCD $3
 MSTEST $32
 MSAGENT $10
 MSORRES $4
 MSORRESU $4
 MSSTRESC $4
 MSSTRESN 8
 MSSTRESU $4
 VISITNUM 8
 EPOCH $9
 MSDTC $10
 MSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 MSSEQ='Sequence Number'
 MSTESTCD='Short Name of Assessment'
 MSTEST='Name of Assessment'
 MSAGENT='Agent Name'
 MSORRES='Result or Finding in Original Units'
 MSORRESU='Original Units'
 MSSTRESC='Result or Finding in Standard Format'
 MSSTRESN='Numeric Result/Finding in Standard Units'
 MSSTRESU='Standard Units'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 MSDTC='Date/Time of Collection'
 MSDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 MSSEQ
 MSTESTCD :$3.
 MSTEST :$32.
 MSAGENT :$10.
 MSORRES :$4.
 MSORRESU :$4.
 MSSTRESC :$4.
 MSSTRESN
 MSSTRESU :$4.
 VISITNUM
 EPOCH :$9.
 MSDTC :$10.
 MSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(MSDTC) and not missing(_refday) then do; MSDY=input(substr(MSDTC,1,10),yymmdd10.)-_refday; if MSDY>=0 then MSDY=MSDY+1; end;else call missing(MSDY);
datalines4;
ABC-001|MS|ABC-001-001|1|MIC|Minimum Inhibitory Concentration|PENICILLIN|0.25|mg/L|0.25|0.25|mg/L|2|TREATMENT|2024-02-29|1
;;;;
run;
data NV;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 NVSEQ 8
 NVTESTCD $6
 NVTEST $6
 NVORRES $6
 NVSTRESC $6
 VISITNUM 8
 EPOCH $9
 NVDTC $10
 NVDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 NVSEQ='Sequence Number'
 NVTESTCD='Short Name of Nervous System Test'
 NVTEST='Name of Nervous System Test'
 NVORRES='Result or Finding in Original Units'
 NVSTRESC='Character Result/Finding in Std Format'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 NVDTC='Date/Time of Collection'
 NVDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 NVSEQ
 NVTESTCD :$6.
 NVTEST :$6.
 NVORRES :$6.
 NVSTRESC :$6.
 VISITNUM
 EPOCH :$9.
 NVDTC :$10.
 NVDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(NVDTC) and not missing(_refday) then do; NVDY=input(substr(NVDTC,1,10),yymmdd10.)-_refday; if NVDY>=0 then NVDY=NVDY+1; end;else call missing(NVDY);
datalines4;
ABC-001|NV|ABC-001-001|1|TREMOR|Tremor|ABSENT|ABSENT|2|TREATMENT|2024-02-29|1
;;;;
run;
data OE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 FOCID $2
 OESEQ 8
 OETESTCD $4
 OETEST $20
 OEORRES $6
 OEORRESU $4
 OESTRESC $6
 OESTRESN 8
 OESTRESU $4
 OELOC $4
 OELAT $9
 OEDIR $8
 OEMETHOD $21
 OELOBXFL $1
 VISITNUM 8
 EPOCH $9
 OEDTC $10
 OEDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 FOCID='Focus of Study-Specific Interest'
 OESEQ='Sequence Number'
 OETESTCD='Short Name of Ophthalmic Test or Exam'
 OETEST='Name of Ophthalmic Test or Exam'
 OEORRES='Result or Finding in Original Units'
 OEORRESU='Original Units'
 OESTRESC='Character Result/Finding in Std Format'
 OESTRESN='Numeric Result/Finding in Standard Units'
 OESTRESU='Standard Units'
 OELOC='Location Used for the Measurement'
 OELAT='Laterality'
 OEDIR='Directionality'
 OEMETHOD='Method of Test or Examination'
 OELOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 OEDTC='Date/Time of Collection'
 OEDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 FOCID :$2.
 OESEQ
 OETESTCD :$4.
 OETEST :$20.
 OEORRES :$6.
 OEORRESU :$4.
 OESTRESC :$6.
 OESTRESN
 OESTRESU :$4.
 OELOC :$4.
 OELAT :$9.
 OEDIR :$8.
 OEMETHOD :$21.
 OELOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 OEDTC :$10.
 OEDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(OEDTC) and not missing(_refday) then do; OEDY=input(substr(OEDTC,1,10),yymmdd10.)-_refday; if OEDY>=0 then OEDY=OEDY+1; end;else call missing(OEDY);
datalines4;
ABC-001|OE|ABC-001-001|OU|1|INTP|Interpretation|NORMAL||NORMAL|||LENS|BILATERAL|MULTIPLE|SLIT LAMP|Y|1|SCREENING|2024-02-28|-1
ABC-001|OE|ABC-001-001|OD|2|IOP|Intraocular Pressure|15|mmHg|15|15|mmHg|EYE|RIGHT||APPLANATION TONOMETRY|Y|1|SCREENING|2024-02-28|-1
;;;;
run;
data OI;
length STUDYID $7
 DOMAIN $2
 NHOID $6
 OISEQ 8
 OIPARMCD $8
 OIPARM $8
 OIVAL $3;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 NHOID='Non-host Organism Identifier'
 OISEQ='Sequence Number'
 OIPARMCD='Non-host Organism ID Element Short Name'
 OIPARM='Non-host Organism ID Element Name'
 OIVAL='Non-host Organism ID Element Value';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 NHOID :$6.
 OISEQ
 OIPARMCD :$8.
 OIPARM :$8.
 OIVAL :$3.;
datalines4;
ABC-001|OI|HCV2C|1|SPECIES|Species|HCV
ABC-001|OI|HCV2C|2|GENOTYPE|Genotype|2
ABC-001|OI|HCV2C|3|SUBTYPE|Subtype|C
ABC-001|OI|HIV1MC|1|SPECIES|Species|HIV
ABC-001|OI|HIV1MC|2|TYPE|Type|1
ABC-001|OI|HIV1MC|3|GROUP|Group|M
ABC-001|OI|HIV1MC|4|SUBTYPE|Subtype|C
;;;;
run;
data PC;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 POOLID $2
 PCSEQ 8
 PCTESTCD $5
 PCTEST $6
 PCCAT $6
 PCORRES $4
 PCORRESU $5
 PCSTRESC $4
 PCSTRESN 8
 PCSTRESU $5
 PCNAM $7
 PCSPEC $6
 PCLLOQ 8
 PCULOQ 8
 VISITNUM 8
 EPOCH $9
 PCDTC $19
 PCDY 8
 PCTPT $7
 PCTPTNUM 8
 PCELTM $4
 PCTPTREF $10
 PCRFTDTC $19;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 POOLID='Pool Identifier'
 PCSEQ='Sequence Number'
 PCTESTCD='Pharmacokinetic Test Short Name'
 PCTEST='Pharmacokinetic Test Name'
 PCCAT='Test Category'
 PCORRES='Result or Finding in Original Units'
 PCORRESU='Original Units'
 PCSTRESC='Character Result/Finding in Std Format'
 PCSTRESN='Numeric Result/Finding in Standard Units'
 PCSTRESU='Standard Units'
 PCNAM='Vendor Name'
 PCSPEC='Specimen Material Type'
 PCLLOQ='Lower Limit of Quantitation'
 PCULOQ='Upper Limit of Quantitation'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 PCDTC='Date/Time of Specimen Collection'
 PCDY='Actual Study Day of Specimen Collection'
 PCTPT='Planned Time Point Name'
 PCTPTNUM='Planned Time Point Number'
 PCELTM='Planned Elapsed Time from Time Point Ref'
 PCTPTREF='Time Point Reference'
 PCRFTDTC='Date/Time of Reference Point';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 POOLID :$2.
 PCSEQ
 PCTESTCD :$5.
 PCTEST :$6.
 PCCAT :$6.
 PCORRES :$4.
 PCORRESU :$5.
 PCSTRESC :$4.
 PCSTRESN
 PCSTRESU :$5.
 PCNAM :$7.
 PCSPEC :$6.
 PCLLOQ
 PCULOQ
 VISITNUM
 EPOCH :$9.
 PCDTC :$19.
 PCDY
 PCTPT :$7.
 PCTPTNUM
 PCELTM :$4.
 PCTPTREF :$10.
 PCRFTDTC :$19.;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=coalescec(usubjid,poolid);call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(PCDTC) and not missing(_refday) then do; PCDY=input(substr(PCDTC,1,10),yymmdd10.)-_refday; if PCDY>=0 then PCDY=PCDY+1; end;else call missing(PCDY);
datalines4;
ABC-001|PC|ABC-001-001||1|DRUGA|Drug A|DRUG A|<0.5|ng/mL|<0.5||ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T10:00:00|1|1 HOUR|1|PT1H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC|ABC-001-001||2|DRUGA|Drug A|DRUG A|5|ng/mL|5|5|ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T11:00:00|1|2 HOURS|2|PT2H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC|ABC-001-001||3|DRUGA|Drug A|DRUG A|2|ng/mL|2|2|ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T13:00:00|1|4 HOURS|4|PT4H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC|ABC-001-003||1|DRUGA|Drug A|DRUG A|<0.5|ng/mL|<0.5||ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T10:00:00|1|1 HOUR|1|PT1H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC|ABC-001-003||2|DRUGA|Drug A|DRUG A|3|ng/mL|3|3|ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T11:00:00|1|2 HOURS|2|PT2H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC|ABC-001-003||3|DRUGA|Drug A|DRUG A|2|ng/mL|2|2|ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T13:00:00|1|4 HOURS|4|PT4H|DAY 1 DOSE|2024-02-29T09:00:00
ABC-001|PC||P1|1|DRUGA|Drug A|DRUG A|4|ng/mL|4|4|ng/mL|CENTRAL|PLASMA|0.5|50|2|TREATMENT|2024-02-29T11:00:00|1|2 HOURS|2|PT2H|DAY 1 DOSE|2024-02-29T09:00:00
;;;;
run;
data PE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 PESEQ 8
 PETESTCD $7
 PETEST $18
 PEORRES $6
 PESTRESC $6
 VISITNUM 8
 EPOCH $9
 PEDTC $10
 PEDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 PESEQ='Sequence Number'
 PETESTCD='Body System Examined Short Name'
 PETEST='Body System Examined'
 PEORRES='Verbatim Examination Finding'
 PESTRESC='Character Result/Finding in Std Format'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 PEDTC='Date/Time of Examination'
 PEDY='Study Day of Examination';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 PESEQ
 PETESTCD :$7.
 PETEST :$18.
 PEORRES :$6.
 PESTRESC :$6.
 VISITNUM
 EPOCH :$9.
 PEDTC :$10.
 PEDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(PEDTC) and not missing(_refday) then do; PEDY=input(substr(PEDTC,1,10),yymmdd10.)-_refday; if PEDY>=0 then PEDY=PEDY+1; end;else call missing(PEDY);
datalines4;
ABC-001|PE|ABC-001-001|1|GENERAL|General Appearance|NORMAL|NORMAL|2|TREATMENT|2024-02-29|1
;;;;
run;
data PP;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 PPSEQ 8
 PPTESTCD $4
 PPTEST $8
 PPCAT $6
 PPORRES $1
 PPORRESU $5
 PPSTRESC $1
 PPSTRESN 8
 PPSTRESU $5
 PPSPEC $6
 EPOCH $9
 PPDTC $19
 PPDY 8
 PPTPTREF $10
 PPRFTDTC $19
 PPSTINT $4
 PPENINT $4;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 PPSEQ='Sequence Number'
 PPTESTCD='Parameter Short Name'
 PPTEST='Parameter Name'
 PPCAT='Parameter Category'
 PPORRES='Result or Finding in Original Units'
 PPORRESU='Original Units'
 PPSTRESC='Character Result/Finding in Std Format'
 PPSTRESN='Numeric Result/Finding in Standard Units'
 PPSTRESU='Standard Units'
 PPSPEC='Specimen Material Type'
 EPOCH='Epoch'
 PPDTC='Date/Time of Parameter Calculations'
 PPDY='Study Day of Parameter Calculations'
 PPTPTREF='Time Point Reference'
 PPRFTDTC='Date/Time of Reference Point'
 PPSTINT='Planned Start of Assessment Interval'
 PPENINT='Planned End of Assessment Interval';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 PPSEQ
 PPTESTCD :$4.
 PPTEST :$8.
 PPCAT :$6.
 PPORRES :$1.
 PPORRESU :$5.
 PPSTRESC :$1.
 PPSTRESN
 PPSTRESU :$5.
 PPSPEC :$6.
 EPOCH :$9.
 PPDTC :$19.
 PPDY
 PPTPTREF :$10.
 PPRFTDTC :$19.
 PPSTINT :$4.
 PPENINT :$4.;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(PPDTC) and not missing(_refday) then do; PPDY=input(substr(PPDTC,1,10),yymmdd10.)-_refday; if PPDY>=0 then PPDY=PPDY+1; end;else call missing(PPDY);
datalines4;
ABC-001|PP|ABC-001-001|1|CMAX|Max Conc|DRUG A|5|ng/mL|5|5|ng/mL|PLASMA|TREATMENT|2024-02-29T13:00:00|1|DAY 1 DOSE|2024-02-29T09:00:00|PT0H|PT4H
ABC-001|PP|ABC-001-003|1|CMAX|Max Conc|DRUG A|3|ng/mL|3|3|ng/mL|PLASMA|TREATMENT|2024-02-29T13:00:00|1|DAY 1 DOSE|2024-02-29T09:00:00|PT0H|PT4H
;;;;
run;
data PR;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 PRSEQ 8
 PRTRT $5
 EPOCH $9
 PRSTDTC $19
 PRENDTC $19
 PRSTDY 8
 PRENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 PRSEQ='Sequence Number'
 PRTRT='Reported Name of Procedure'
 EPOCH='Epoch'
 PRSTDTC='Start Date/Time of Procedure'
 PRENDTC='End Date/Time of Procedure'
 PRSTDY='Study Day of Start of Procedure'
 PRENDY='Study Day of End of Procedure';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 PRSEQ
 PRTRT :$5.
 EPOCH :$9.
 PRSTDTC :$19.
 PRENDTC :$19.
 PRSTDY
 PRENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(PRSTDTC) and not missing(_refday) then do; PRSTDY=input(substr(PRSTDTC,1,10),yymmdd10.)-_refday; if PRSTDY>=0 then PRSTDY=PRSTDY+1; end;else call missing(PRSTDY);
if not missing(PRENDTC) and not missing(_refday) then do; PRENDY=input(substr(PRENDTC,1,10),yymmdd10.)-_refday; if PRENDY>=0 then PRENDY=PRENDY+1; end;else call missing(PRENDY);
datalines4;
ABC-001|PR|ABC-001-001|1|X-RAY|SCREENING|2024-02-29T08:15:00|2024-02-29T08:15:00|1|1
;;;;
run;
data QSCG;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 QSSEQ 8
 QSTESTCD $8
 QSTEST $40
 QSCAT $5
 QSORRES $14
 QSSTRESC $1
 QSSTRESN 8
 QSSTAT $8
 QSREASND $17
 QSLOBXFL $1
 QSDRVFL $1
 VISITNUM 8
 VISIT $9
 EPOCH $9
 QSDTC $10
 QSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 QSSEQ='Sequence Number'
 QSTESTCD='Question Short Name'
 QSTEST='Question Name'
 QSCAT='Category of Question'
 QSORRES='Finding in Original Units'
 QSSTRESC='Character Result/Finding in Std Format'
 QSSTRESN='Numeric Finding in Standard Units'
 QSSTAT='Completion Status'
 QSREASND='Reason Not Performed'
 QSLOBXFL='Last Observation Before Exposure Flag'
 QSDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 QSDTC='Date/Time of Finding'
 QSDY='Study Day of Finding';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 QSSEQ
 QSTESTCD :$8.
 QSTEST :$40.
 QSCAT :$5.
 QSORRES :$14.
 QSSTRESC :$1.
 QSSTRESN
 QSSTAT :$8.
 QSREASND :$17.
 QSLOBXFL :$1.
 QSDRVFL :$1.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 QSDTC :$10.
 QSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(QSDTC) and not missing(_refday) then do; QSDY=input(substr(QSDTC,1,10),yymmdd10.)-_refday; if QSDY>=0 then QSDY=QSDY+1; end;else call missing(QSDY);
datalines4;
ABC-001|QS|ABC-001-001|1|CGI0201|CGI02-Severity|CGI|Normal|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
;;;;
run;
data QSPH;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 QSSEQ 8
 QSTESTCD $8
 QSTEST $40
 QSCAT $5
 QSORRES $14
 QSSTRESC $1
 QSSTRESN 8
 QSSTAT $8
 QSREASND $17
 QSLOBXFL $1
 QSDRVFL $1
 VISITNUM 8
 VISIT $9
 EPOCH $9
 QSDTC $10
 QSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 QSSEQ='Sequence Number'
 QSTESTCD='Question Short Name'
 QSTEST='Question Name'
 QSCAT='Category of Question'
 QSORRES='Finding in Original Units'
 QSSTRESC='Character Result/Finding in Std Format'
 QSSTRESN='Numeric Finding in Standard Units'
 QSSTAT='Completion Status'
 QSREASND='Reason Not Performed'
 QSLOBXFL='Last Observation Before Exposure Flag'
 QSDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 QSDTC='Date/Time of Finding'
 QSDY='Study Day of Finding';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 QSSEQ
 QSTESTCD :$8.
 QSTEST :$40.
 QSCAT :$5.
 QSORRES :$14.
 QSSTRESC :$1.
 QSSTRESN
 QSSTAT :$8.
 QSREASND :$17.
 QSLOBXFL :$1.
 QSDRVFL :$1.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 QSDTC :$10.
 QSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(QSDTC) and not missing(_refday) then do; QSDY=input(substr(QSDTC,1,10),yymmdd10.)-_refday; if QSDY>=0 then QSDY=QSDY+1; end;else call missing(QSDY);
datalines4;
ABC-001|QS|ABC-001-001|5|PHQ0111|PHQ01-Total Score|PHQ-9||9|9||||Y|4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|6|PHQ0101|PHQ01-Little Interest/Pleasure in Things|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|7|PHQ0102|PHQ01-Feeling Down Depressed or Hopeless|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|8|PHQ0103|PHQ01-Trouble Falling or Staying Asleep|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|9|PHQ0104|PHQ01-Feeling Tired or Little Energy|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|10|PHQ0105|PHQ01-Poor Appetite or Overeating|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|11|PHQ0106|PHQ01-Feeling Bad About Yourself|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|12|PHQ0107|PHQ01-Trouble Concentrating on Things|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|13|PHQ0108|PHQ01-Moving Slowly or Fidgety/Restless|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|14|PHQ0109|PHQ01-Thoughts You Be Better Off Dead|PHQ-9|Several days|1|1|||||4|DAY 15|FOLLOW-UP|2024-03-14|15
ABC-001|QS|ABC-001-001|15|PHQ0101|PHQ01-Little Interest/Pleasure in Things|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|16|PHQ0102|PHQ01-Feeling Down Depressed or Hopeless|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|17|PHQ0103|PHQ01-Trouble Falling or Staying Asleep|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|18|PHQ0104|PHQ01-Feeling Tired or Little Energy|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|19|PHQ0105|PHQ01-Poor Appetite or Overeating|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|20|PHQ0106|PHQ01-Feeling Bad About Yourself|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|21|PHQ0107|PHQ01-Trouble Concentrating on Things|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|22|PHQ0108|PHQ01-Moving Slowly or Fidgety/Restless|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|23|PHQ0109|PHQ01-Thoughts You Be Better Off Dead|PHQ-9|Several days|1|1|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|24|PHQ0111|PHQ01-Total Score|PHQ-9||9|9|||Y|Y|1|SCREENING|SCREENING|2024-02-28|-1
;;;;
run;
data QSPI;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 QSSEQ 8
 QSTESTCD $8
 QSTEST $40
 QSCAT $5
 QSORRES $14
 QSSTRESC $1
 QSSTRESN 8
 QSSTAT $8
 QSREASND $17
 QSLOBXFL $1
 QSDRVFL $1
 VISITNUM 8
 VISIT $9
 EPOCH $9
 QSDTC $10
 QSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 QSSEQ='Sequence Number'
 QSTESTCD='Question Short Name'
 QSTEST='Question Name'
 QSCAT='Category of Question'
 QSORRES='Finding in Original Units'
 QSSTRESC='Character Result/Finding in Std Format'
 QSSTRESN='Numeric Finding in Standard Units'
 QSSTAT='Completion Status'
 QSREASND='Reason Not Performed'
 QSLOBXFL='Last Observation Before Exposure Flag'
 QSDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 QSDTC='Date/Time of Finding'
 QSDY='Study Day of Finding';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 QSSEQ
 QSTESTCD :$8.
 QSTEST :$40.
 QSCAT :$5.
 QSORRES :$14.
 QSSTRESC :$1.
 QSSTRESN
 QSSTAT :$8.
 QSREASND :$17.
 QSLOBXFL :$1.
 QSDRVFL :$1.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 QSDTC :$10.
 QSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(QSDTC) and not missing(_refday) then do; QSDY=input(substr(QSDTC,1,10),yymmdd10.)-_refday; if QSDY>=0 then QSDY=QSDY+1; end;else call missing(QSDY);
datalines4;
ABC-001|QS|ABC-001-001|2|PI0101|PI01-Pain Intensity|PI|0|0|0|||Y||1|SCREENING|SCREENING|2024-02-28|-1
;;;;
run;
data QSSW;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 QSSEQ 8
 QSTESTCD $8
 QSTEST $40
 QSCAT $5
 QSORRES $14
 QSSTRESC $1
 QSSTRESN 8
 QSSTAT $8
 QSREASND $17
 QSLOBXFL $1
 QSDRVFL $1
 VISITNUM 8
 VISIT $9
 EPOCH $9
 QSDTC $10
 QSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 QSSEQ='Sequence Number'
 QSTESTCD='Question Short Name'
 QSTEST='Question Name'
 QSCAT='Category of Question'
 QSORRES='Finding in Original Units'
 QSSTRESC='Character Result/Finding in Std Format'
 QSSTRESN='Numeric Finding in Standard Units'
 QSSTAT='Completion Status'
 QSREASND='Reason Not Performed'
 QSLOBXFL='Last Observation Before Exposure Flag'
 QSDRVFL='Derived Flag'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 QSDTC='Date/Time of Finding'
 QSDY='Study Day of Finding';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 QSSEQ
 QSTESTCD :$8.
 QSTEST :$40.
 QSCAT :$5.
 QSORRES :$14.
 QSSTRESC :$1.
 QSSTRESN
 QSSTAT :$8.
 QSREASND :$17.
 QSLOBXFL :$1.
 QSDRVFL :$1.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 QSDTC :$10.
 QSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(QSDTC) and not missing(_refday) then do; QSDY=input(substr(QSDTC,1,10),yymmdd10.)-_refday; if QSDY>=0 then QSDY=QSDY+1; end;else call missing(QSDY);
datalines4;
ABC-001|QS|ABC-001-001|3|SWLS0101|SWLS01-My Life is Close to Ideal|SWLS|Slightly agree|5|5|||Y||1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|QS|ABC-001-001|4|SWLS0102|SWLS01-My Life Conditions are Excellent|SWLS||||NOT DONE|LOGICALLY SKIPPED|||1|SCREENING|SCREENING|2024-02-28|-1
;;;;
run;
data RE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 RESEQ 8
 RETESTCD $6
 RETEST $36
 REORRES $4
 REORRESU $1
 REORREF $1
 RESTRESC $4
 RESTRESN 8
 RESTRESU $1
 RESTREFC $1
 RESTREFN 8
 RELOBXFL $1
 VISITNUM 8
 EPOCH $9
 REDTC $10
 REDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 RESEQ='Sequence Number'
 RETESTCD='Short Name of Respiratory Test'
 RETEST='Name of Respiratory Test'
 REORRES='Result or Finding in Original Units'
 REORRESU='Original Units'
 REORREF='Reference Result in Original Units'
 RESTRESC='Character Result/Finding in Std Format'
 RESTRESN='Numeric Result/Finding in Standard Units'
 RESTRESU='Standard Units'
 RESTREFC='Character Reference Result'
 RESTREFN='Numeric Reference Result in Std Units'
 RELOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 REDTC='Date/Time of Collection'
 REDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 RESEQ
 RETESTCD :$6.
 RETEST :$36.
 REORRES :$4.
 REORRESU :$1.
 REORREF :$1.
 RESTRESC :$4.
 RESTRESN
 RESTRESU :$1.
 RESTREFC :$1.
 RESTREFN
 RELOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 REDTC :$10.
 REDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(REDTC) and not missing(_refday) then do; REDY=input(substr(REDTC,1,10),yymmdd10.)-_refday; if REDY>=0 then REDY=REDY+1; end;else call missing(REDY);
datalines4;
ABC-001|RE|ABC-001-001|1|FEV1|Forced Expiratory Volume in 1 Second|2.73|L|3|2.73|2.73|L|3|3|Y|1|SCREENING|2024-02-28|-1
ABC-001|RE|ABC-001-001|2|FEV1PP|Percent Predicted FEV1|91|%||91|91|%|||Y|1|SCREENING|2024-02-28|-1
;;;;
run;
data RELREC;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $7
 IDVARVAL $1
 RELTYPE $4
 RELID $3;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 RELTYPE='Relationship Type'
 RELID='Relationship Identifier';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$7.
 IDVARVAL :$1.
 RELTYPE :$4.
 RELID :$3.;
datalines4;
ABC-001|AE|ABC-001-001|AESEQ|1||1
ABC-001|CM|ABC-001-001|CMSEQ|1||1
ABC-001|TR||TRLNKID||MANY|100
ABC-001|TU||TULNKID||ONE|100
ABC-001|PP|ABC-001-001|PPSEQ|1||PK1
ABC-001|PC|ABC-001-001|PCSEQ|1||PK1
ABC-001|PC|ABC-001-001|PCSEQ|2||PK1
ABC-001|PC|ABC-001-001|PCSEQ|3||PK1
ABC-001|PP|ABC-001-003|PPSEQ|1||PK3
ABC-001|PC|ABC-001-003|PCSEQ|1||PK3
ABC-001|PC|ABC-001-003|PCSEQ|2||PK3
ABC-001|PC|ABC-001-003|PCSEQ|3||PK3
;;;;
run;
data RELSPEC;
length STUDYID $7
 USUBJID $11
 REFID $2
 SPEC $6
 PARENT $2
 LEVEL 8;
label STUDYID='Study Identifier'
 USUBJID='Unique Subject Identifier'
 REFID='Specimen ID'
 SPEC='Specimen Type'
 PARENT='Specimen Parent'
 LEVEL='Specimen Level';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 USUBJID :$11.
 REFID :$2.
 SPEC :$6.
 PARENT :$2.
 LEVEL;
datalines4;
ABC-001|ABC-001-001|S1|BLOOD||1
ABC-001|ABC-001-001|S2|PLASMA|S1|2
ABC-001|ABC-001-001|S3|PLASMA|S2|3
;;;;
run;
data RELSUB;
length STUDYID $7
 USUBJID $11
 RSUBJID $11
 SREL $18;
label STUDYID='Study Identifier'
 USUBJID='Unique Subject Identifier'
 RSUBJID='Related Subject or Pool Identifier'
 SREL='Subject Relationship';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 USUBJID :$11.
 RSUBJID :$11.
 SREL :$18.;
datalines4;
ABC-001|ABC-001-001|ABC-001-007|MOTHER, BIOLOGICAL
ABC-001|ABC-001-001|ABC-001-008|MOTHER, BIOLOGICAL
ABC-001|ABC-001-007|ABC-001-001|CHILD, BIOLOGICAL
ABC-001|ABC-001-007|ABC-001-008|TWIN, DIZYGOTIC
ABC-001|ABC-001-008|ABC-001-001|CHILD, BIOLOGICAL
ABC-001|ABC-001-008|ABC-001-007|TWIN, DIZYGOTIC
;;;;
run;
data RP;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 RPSEQ 8
 RPTESTCD $8
 RPTEST $32
 RPORRES $10
 RPSTRESC $10
 RPSTRESN 8
 RPLOBXFL $1
 VISITNUM 8
 EPOCH $9
 RPDTC $10
 RPDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 RPSEQ='Sequence Number'
 RPTESTCD='Short Name of Reproductive Test'
 RPTEST='Name of Reproductive Test'
 RPORRES='Result or Finding in Original Units'
 RPSTRESC='Character Result/Finding in Std Format'
 RPSTRESN='Numeric Result/Finding in Standard Units'
 RPLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 RPDTC='Date/Time of Collection'
 RPDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 RPSEQ
 RPTESTCD :$8.
 RPTEST :$32.
 RPORRES :$10.
 RPSTRESC :$10.
 RPSTRESN
 RPLOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 RPDTC :$10.
 RPDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(RPDTC) and not missing(_refday) then do; RPDY=input(substr(RPDTC,1,10),yymmdd10.)-_refday; if RPDY>=0 then RPDY=RPDY+1; end;else call missing(RPDY);
datalines4;
ABC-001|RP|ABC-001-002|1|INABORTN|Number of Induced Abortions|0|0|0|Y|1|SCREENING|2024-02-28|-1
ABC-001|RP|ABC-001-002|2|CHILDPOT|Childbearing Potential|YES|Y||Y|1|SCREENING|2024-02-28|-1
ABC-001|RP|ABC-001-002|3|LMPSTDTC|Last Menstrual Period Start Date|2024-01-29|2024-01-29||Y|1|SCREENING|2024-02-28|-1
;;;;
run;
data RS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 RSSEQ 8
 RSTESTCD $8
 RSTEST $16
 RSCAT $10
 RSORRES $2
 RSSTRESC $2
 RSEVAL $12
 VISITNUM 8
 EPOCH $9
 RSDTC $19
 RSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 RSSEQ='Sequence Number'
 RSTESTCD='Assessment Short Name'
 RSTEST='Assessment Name'
 RSCAT='Category for Assessment'
 RSORRES='Result or Finding in Original Units'
 RSSTRESC='Character Result/Finding in Std Format'
 RSEVAL='Evaluator'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 RSDTC='Date/Time of Assessment'
 RSDY='Study Day of Assessment';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 RSSEQ
 RSTESTCD :$8.
 RSTEST :$16.
 RSCAT :$10.
 RSORRES :$2.
 RSSTRESC :$2.
 RSEVAL :$12.
 VISITNUM
 EPOCH :$9.
 RSDTC :$19.
 RSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(RSDTC) and not missing(_refday) then do; RSDY=input(substr(RSDTC,1,10),yymmdd10.)-_refday; if RSDY>=0 then RSDY=RSDY+1; end;else call missing(RSDY);
datalines4;
ABC-001|RS|ABC-001-001|1|OVRLRESP|Overall Response|RECIST 1.1|PR|PR|INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|RS|ABC-001-002|1|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|RS|ABC-001-002|2|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|RS|ABC-001-003|1|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|RS|ABC-001-003|2|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|RS|ABC-001-004|1|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|RS|ABC-001-004|2|OVRLRESP|Overall Response|RECIST 1.1|SD|SD|INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
;;;;
run;
data SC;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SCSEQ 8
 SCTESTCD $8
 SCTEST $19
 SCORRES $2
 SCORRESU $5
 SCSTRESC $2
 SCSTRESN 8
 SCSTRESU $5
 VISITNUM 8
 VISIT $5
 VISITDY 8
 SCDTC $19
 SCDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SCSEQ='Sequence Number'
 SCTESTCD='Subject Characteristic Short Name'
 SCTEST='Subject Characteristic'
 SCORRES='Result or Finding in Original Units'
 SCORRESU='Original Units'
 SCSTRESC='Character Result/Finding in Std Format'
 SCSTRESN='Numeric Result/Finding in Standard Units'
 SCSTRESU='Standard Units'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 VISITDY='Planned Study Day of Visit'
 SCDTC='Date/Time of Collection'
 SCDY='Study Day of Examination';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SCSEQ
 SCTESTCD :$8.
 SCTEST :$19.
 SCORRES :$2.
 SCORRESU :$5.
 SCSTRESC :$2.
 SCSTRESN
 SCSTRESU :$5.
 VISITNUM
 VISIT :$5.
 VISITDY
 SCDTC :$19.
 SCDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SCDTC) and not missing(_refday) then do; SCDY=input(substr(SCDTC,1,10),yymmdd10.)-_refday; if SCDY>=0 then SCDY=SCDY+1; end;else call missing(SCDY);
datalines4;
ABC-001|SC|ABC-001-001|1|AGESTSMK|Age Started Smoking|20|YEARS|20|20|YEARS|2|DAY 1|1|2024-02-29T08:15:00|1
;;;;
run;
data SE;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SESEQ 8
 ETCD $4
 ELEMENT $9
 TAETORD 8
 EPOCH $9
 SESTDTC $19
 SEENDTC $19
 SESTDY 8
 SEENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SESEQ='Sequence Number'
 ETCD='Element Code'
 ELEMENT='Description of Element'
 TAETORD='Planned Order of Element within Arm'
 EPOCH='Epoch'
 SESTDTC='Start Date/Time of Element'
 SEENDTC='End Date/Time of Element'
 SESTDY='Study Day of Start of Element'
 SEENDY='Study Day of End of Element';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SESEQ
 ETCD :$4.
 ELEMENT :$9.
 TAETORD
 EPOCH :$9.
 SESTDTC :$19.
 SEENDTC :$19.
 SESTDY
 SEENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SESTDTC) and not missing(_refday) then do; SESTDY=input(substr(SESTDTC,1,10),yymmdd10.)-_refday; if SESTDY>=0 then SESTDY=SESTDY+1; end;else call missing(SESTDY);
if not missing(SEENDTC) and not missing(_refday) then do; SEENDY=input(substr(SEENDTC,1,10),yymmdd10.)-_refday; if SEENDY>=0 then SEENDY=SEENDY+1; end;else call missing(SEENDY);
datalines4;
ABC-001|SE|ABC-001-001|1|SCRN|Screen|1|SCREENING|2024-02-20T09:00:00|2024-02-29T09:00:00|-9|1
ABC-001|SE|ABC-001-001|2|TRTA|Drug A|2|TREATMENT|2024-02-29T09:00:00|2024-03-14T09:00:00|1|15
ABC-001|SE|ABC-001-001|3|FU|Follow-up|3|FOLLOW-UP|2024-03-14T09:00:00|2024-03-15T12:00:00|15|16
ABC-001|SE|ABC-001-002|1|SCRN|Screen|1|SCREENING|2024-02-20T09:00:00|2024-02-29T09:00:00|-9|1
ABC-001|SE|ABC-001-002|2|PBO|Placebo|2|TREATMENT|2024-02-29T09:00:00|2024-03-14T09:00:00|1|15
ABC-001|SE|ABC-001-002|3|FU|Follow-up|3|FOLLOW-UP|2024-03-14T09:00:00|2024-03-28T12:00:00|15|29
ABC-001|SE|ABC-001-003|1|SCRN|Screen|1|SCREENING|2024-02-20T09:00:00|2024-02-29T09:00:00|-9|1
ABC-001|SE|ABC-001-003|2|TRTA|Drug A|2|TREATMENT|2024-02-29T09:00:00|2024-03-14T09:00:00|1|15
ABC-001|SE|ABC-001-003|3|FU|Follow-up|3|FOLLOW-UP|2024-03-14T09:00:00|2024-03-28T12:00:00|15|29
ABC-001|SE|ABC-001-004|1|SCRN|Screen|1|SCREENING|2024-02-20T09:00:00|2024-02-29T09:00:00|-9|1
ABC-001|SE|ABC-001-004|2|PBO|Placebo|2|TREATMENT|2024-02-29T09:00:00|2024-03-14T09:00:00|1|15
ABC-001|SE|ABC-001-004|3|FU|Follow-up|3|FOLLOW-UP|2024-03-14T09:00:00|2024-03-28T12:00:00|15|29
ABC-001|SE|ABC-001-007|1|SCRN|Screen||SCREENING|2024-02-20T09:00:00|2024-02-23T12:00:00||
ABC-001|SE|ABC-001-008|1|SCRN|Screen||SCREENING|2024-02-20T09:00:00|2024-02-23T12:00:00||
;;;;
run;
data SM;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SMSEQ 8
 MIDS $5
 MIDSTYPE $18
 EPOCH $9
 SMSTDTC $19
 SMENDTC $19
 SMSTDY 8
 SMENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SMSEQ='Sequence Number'
 MIDS='Disease Milestone Instance Name'
 MIDSTYPE='Disease Milestone Type'
 EPOCH='Epoch'
 SMSTDTC='Start Date/Time of Milestone'
 SMENDTC='End Date/Time of Milestone'
 SMSTDY='Study Day of Start of Milestone'
 SMENDY='Study Day of End of Milestone';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SMSEQ
 MIDS :$5.
 MIDSTYPE :$18.
 EPOCH :$9.
 SMSTDTC :$19.
 SMENDTC :$19.
 SMSTDY
 SMENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SMSTDTC) and not missing(_refday) then do; SMSTDY=input(substr(SMSTDTC,1,10),yymmdd10.)-_refday; if SMSTDY>=0 then SMSTDY=SMSTDY+1; end;else call missing(SMSTDY);
if not missing(SMENDTC) and not missing(_refday) then do; SMENDY=input(substr(SMENDTC,1,10),yymmdd10.)-_refday; if SMENDY>=0 then SMENDY=SMENDY+1; end;else call missing(SMENDY);
datalines4;
ABC-001|SM|ABC-001-001|1|DIAG|DIAGNOSIS|SCREENING|2024-02-28||-1|
ABC-001|SM|ABC-001-001|2|HYPO1|HYPOGLYCEMIC EVENT|TREATMENT|2024-02-29T10:00:00|2024-02-29T11:00:00|1|1
;;;;
run;
data SR;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SRSEQ 8
 SRTESTCD $8
 SRTEST $19
 SROBJ $9
 SRORRES $3
 SRORRESU $2
 SRSTRESC $3
 SRSTRESN 8
 SRSTRESU $2
 VISITNUM 8
 EPOCH $9
 SRDTC $19
 SRDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SRSEQ='Sequence Number'
 SRTESTCD='Skin Response Test or Exam Short Name'
 SRTEST='Skin Response Test or Examination Name'
 SROBJ='Object of the Observation'
 SRORRES='Results or Findings in Original Units'
 SRORRESU='Original Units'
 SRSTRESC='Character Result/Finding in Std Format'
 SRSTRESN='Numeric Results/Findings in Std. Units'
 SRSTRESU='Standard Units'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 SRDTC='Date/Time of Collection'
 SRDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SRSEQ
 SRTESTCD :$8.
 SRTEST :$19.
 SROBJ :$9.
 SRORRES :$3.
 SRORRESU :$2.
 SRSTRESC :$3.
 SRSTRESN
 SRSTRESU :$2.
 VISITNUM
 EPOCH :$9.
 SRDTC :$19.
 SRDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SRDTC) and not missing(_refday) then do; SRDY=input(substr(SRDTC,1,10),yymmdd10.)-_refday; if SRDY>=0 then SRDY=SRDY+1; end;else call missing(SRDY);
datalines4;
ABC-001|SR|ABC-001-001|1|FLRMDIAM|Flare Mean Diameter|HISTAMINE|<2|cm|<20||mm|2|TREATMENT|2024-02-29T10:30:00|1
ABC-001|SR|ABC-001-001|2|FLRMDIAM|Flare Mean Diameter|HISTAMINE|2.1|cm|21|21|mm|3|TREATMENT|2024-03-07T10:30:00|8
;;;;
run;
data SS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SSSEQ 8
 SSTESTCD $8
 SSTEST $15
 SSORRES $6
 SSSTRESC $5
 VISITNUM 8
 VISIT $6
 VISITDY 8
 EPOCH $9
 SSDTC $19
 SSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SSSEQ='Sequence Number'
 SSTESTCD='Status Short Name'
 SSTEST='Status Name'
 SSORRES='Result or Finding Original Result'
 SSSTRESC='Character Result/Finding in Std Format'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 VISITDY='Planned Study Day of Visit'
 EPOCH='Epoch'
 SSDTC='Date/Time of Assessment'
 SSDY='Study Day of Assessment';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SSSEQ
 SSTESTCD :$8.
 SSTEST :$15.
 SSORRES :$6.
 SSSTRESC :$5.
 VISITNUM
 VISIT :$6.
 VISITDY
 EPOCH :$9.
 SSDTC :$19.
 SSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SSDTC) and not missing(_refday) then do; SSDY=input(substr(SSDTC,1,10),yymmdd10.)-_refday; if SSDY>=0 then SSDY=SSDY+1; end;else call missing(SSDY);
datalines4;
ABC-001|SS|ABC-001-001|1|SURVSTAT|Survival Status|DEAD|DEAD||||FOLLOW-UP|2024-03-15T12:00:00|16
ABC-001|SS|ABC-001-002|1|SURVSTAT|Survival Status|LIVING|ALIVE|5|DAY 29|29|FOLLOW-UP|2024-03-28T12:00:00|29
ABC-001|SS|ABC-001-003|1|SURVSTAT|Survival Status|LIVING|ALIVE|5|DAY 29|29|FOLLOW-UP|2024-03-28T12:00:00|29
ABC-001|SS|ABC-001-004|1|SURVSTAT|Survival Status|LIVING|ALIVE|5|DAY 29|29|FOLLOW-UP|2024-03-28T12:00:00|29
;;;;
run;
data SU;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 SUSEQ 8
 SUTRT $10
 SUCAT $7
 SUDOSE 8
 EPOCH $9
 SUSTDTC $10
 SUENDTC $10
 SUSTDY 8
 SUENDY 8
 SUSTRTPT $6
 SUSTTPT $19;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 SUSEQ='Sequence Number'
 SUTRT='Reported Name of Substance'
 SUCAT='Category for Substance Use'
 SUDOSE='Substance Use Consumption'
 EPOCH='Epoch'
 SUSTDTC='Start Date/Time of Substance Use'
 SUENDTC='End Date/Time of Substance Use'
 SUSTDY='Study Day of Start of Substance Use'
 SUENDY='Study Day of End of Substance Use'
 SUSTRTPT='Start Relative to Reference Time Point'
 SUSTTPT='Start Reference Time Point';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 SUSEQ
 SUTRT :$10.
 SUCAT :$7.
 SUDOSE
 EPOCH :$9.
 SUSTDTC :$10.
 SUENDTC :$10.
 SUSTDY
 SUENDY
 SUSTRTPT :$6.
 SUSTTPT :$19.;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SUSTDTC) and not missing(_refday) then do; SUSTDY=input(substr(SUSTDTC,1,10),yymmdd10.)-_refday; if SUSTDY>=0 then SUSTDY=SUSTDY+1; end;else call missing(SUSTDY);
if not missing(SUENDTC) and not missing(_refday) then do; SUENDY=input(substr(SUENDTC,1,10),yymmdd10.)-_refday; if SUENDY>=0 then SUENDY=SUENDY+1; end;else call missing(SUENDY);
datalines4;
ABC-001|SU|ABC-001-001|1|CIGARETTES|TOBACCO|3|SCREENING|2024-02-28|2024-02-29|-1|1|BEFORE|2024-02-29T08:15:00
;;;;
run;
data SUPPAE;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $5
 IDVARVAL $1
 QNAM $7
 QLABEL $23
 QVAL $1
 QORIG $7
 QEVAL $1;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 QNAM='Qualifier Variable Name'
 QLABEL='Qualifier Variable Label'
 QVAL='Data Value'
 QORIG='Origin'
 QEVAL='Evaluator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$5.
 IDVARVAL :$1.
 QNAM :$7.
 QLABEL :$23.
 QVAL :$1.
 QORIG :$7.
 QEVAL :$1.;
datalines4;
ABC-001|AE|ABC-001-001|AESEQ|1|AETRTEM|Treatment Emergent Flag|Y|Derived|
;;;;
run;
data SUPPCE;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $5
 IDVARVAL $1
 QNAM $7
 QLABEL $18
 QVAL $9
 QORIG $9
 QEVAL $1;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 QNAM='Qualifier Variable Name'
 QLABEL='Qualifier Variable Label'
 QVAL='Data Value'
 QORIG='Origin'
 QEVAL='Evaluator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$5.
 IDVARVAL :$1.
 QNAM :$7.
 QLABEL :$18.
 QVAL :$9.
 QORIG :$9.
 QEVAL :$1.;
datalines4;
ABC-001|CE|ABC-001-001|CESEQ|1|CEVERIF|Event Verification|CONFIRMED|Collected|
;;;;
run;
data SUPPCM;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $5
 IDVARVAL $1
 QNAM $7
 QLABEL $19
 QVAL $1
 QORIG $9
 QEVAL $1;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 QNAM='Qualifier Variable Name'
 QLABEL='Qualifier Variable Label'
 QVAL='Data Value'
 QORIG='Origin'
 QEVAL='Evaluator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$5.
 IDVARVAL :$1.
 QNAM :$7.
 QLABEL :$19.
 QVAL :$1.
 QORIG :$9.
 QEVAL :$1.;
datalines4;
ABC-001|CM|ABC-001-001|CMSEQ|1|CMVERIF|Medication Verified|Y|Collected|
;;;;
run;
data SUPPHO;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $5
 IDVARVAL $1
 QNAM $6
 QLABEL $10
 QVAL $19
 QORIG $9
 QEVAL $1;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 QNAM='Qualifier Variable Name'
 QLABEL='Qualifier Variable Label'
 QVAL='Data Value'
 QORIG='Origin'
 QEVAL='Evaluator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$5.
 IDVARVAL :$1.
 QNAM :$6.
 QLABEL :$10.
 QVAL :$19.
 QORIG :$9.
 QEVAL :$1.;
datalines4;
ABC-001|HO|ABC-001-001|HOSEQ|2|HOINDC|Indication|PROTOCOL MONITORING|Collected|
;;;;
run;
data SUPPOE;
length STUDYID $7
 RDOMAIN $2
 USUBJID $11
 IDVAR $5
 IDVARVAL $1
 QNAM $6
 QLABEL $16
 QVAL $8
 QORIG $9
 QEVAL $1;
label STUDYID='Study Identifier'
 RDOMAIN='Related Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 IDVAR='Identifying Variable'
 IDVARVAL='Identifying Variable Value'
 QNAM='Qualifier Variable Name'
 QLABEL='Qualifier Variable Label'
 QVAL='Data Value'
 QORIG='Origin'
 QEVAL='Evaluator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 RDOMAIN :$2.
 USUBJID :$11.
 IDVAR :$5.
 IDVARVAL :$1.
 QNAM :$6.
 QLABEL :$16.
 QVAL :$8.
 QORIG :$9.
 QEVAL :$1.;
datalines4;
ABC-001|OE|ABC-001-001|OESEQ|1|OEDIR1|Directionality 1|SUPERIOR|Collected|
ABC-001|OE|ABC-001-001|OESEQ|1|OEDIR2|Directionality 2|TEMPORAL|Collected|
;;;;
run;
data SV;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 VISITNUM 8
 VISIT $9
 SVPRESP $1
 SVOCCUR $1
 VISITDY 8
 SVSTDTC $10
 SVENDTC $10
 SVSTDY 8
 SVENDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 SVPRESP='Pre-specified'
 SVOCCUR='Occurrence'
 VISITDY='Planned Study Day of Visit'
 SVSTDTC='Start Date/Time of Observation'
 SVENDTC='End Date/Time of Observation'
 SVSTDY='Study Day of Start of Observation'
 SVENDY='Study Day of End of Observation';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 VISITNUM
 VISIT :$9.
 SVPRESP :$1.
 SVOCCUR :$1.
 VISITDY
 SVSTDTC :$10.
 SVENDTC :$10.
 SVSTDY
 SVENDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(SVSTDTC) and not missing(_refday) then do; SVSTDY=input(substr(SVSTDTC,1,10),yymmdd10.)-_refday; if SVSTDY>=0 then SVSTDY=SVSTDY+1; end;else call missing(SVSTDY);
if not missing(SVENDTC) and not missing(_refday) then do; SVENDY=input(substr(SVENDTC,1,10),yymmdd10.)-_refday; if SVENDY>=0 then SVENDY=SVENDY+1; end;else call missing(SVENDY);
datalines4;
ABC-001|SV|ABC-001-001|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-28|-9|-1
ABC-001|SV|ABC-001-001|2|DAY 1|Y|Y|1|2024-02-29|2024-02-29|1|1
ABC-001|SV|ABC-001-001|3|DAY 8|Y|Y|8|2024-03-07|2024-03-07|8|8
ABC-001|SV|ABC-001-001|4|DAY 15|Y|Y|15|2024-03-14|2024-03-14|15|15
ABC-001|SV|ABC-001-002|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-28|-9|-1
ABC-001|SV|ABC-001-002|2|DAY 1|Y|Y|1|2024-02-29|2024-02-29|1|1
ABC-001|SV|ABC-001-002|3|DAY 8|Y|Y|8|2024-03-07|2024-03-07|8|8
ABC-001|SV|ABC-001-002|4|DAY 15|Y|Y|15|2024-03-14|2024-03-14|15|15
ABC-001|SV|ABC-001-002|5|DAY 29|Y|Y|29|2024-03-28|2024-03-28|29|29
ABC-001|SV|ABC-001-003|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-28|-9|-1
ABC-001|SV|ABC-001-003|2|DAY 1|Y|Y|1|2024-02-29|2024-02-29|1|1
ABC-001|SV|ABC-001-003|3|DAY 8|Y|Y|8|2024-03-07|2024-03-07|8|8
ABC-001|SV|ABC-001-003|4|DAY 15|Y|Y|15|2024-03-14|2024-03-14|15|15
ABC-001|SV|ABC-001-003|5|DAY 29|Y|Y|29|2024-03-28|2024-03-28|29|29
ABC-001|SV|ABC-001-004|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-28|-9|-1
ABC-001|SV|ABC-001-004|2|DAY 1|Y|Y|1|2024-02-29|2024-02-29|1|1
ABC-001|SV|ABC-001-004|3|DAY 8|Y|Y|8|2024-03-07|2024-03-07|8|8
ABC-001|SV|ABC-001-004|4|DAY 15|Y|Y|15|2024-03-14|2024-03-14|15|15
ABC-001|SV|ABC-001-004|5|DAY 29|Y|Y|29|2024-03-28|2024-03-28|29|29
ABC-001|SV|ABC-001-007|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-23||
ABC-001|SV|ABC-001-008|1|SCREENING|Y|Y|-9|2024-02-20|2024-02-23||
;;;;
run;
data TA;
length STUDYID $7
 DOMAIN $2
 ARMCD $1
 ARM $7
 TAETORD 8
 ETCD $4
 ELEMENT $9
 TABRANCH $21
 TATRANS $74
 EPOCH $9;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 ARMCD='Planned Arm Code'
 ARM='Description of Planned Arm'
 TAETORD='Planned Order of Element within Arm'
 ETCD='Element Code'
 ELEMENT='Description of Element'
 TABRANCH='Branch'
 TATRANS='Transition Rule'
 EPOCH='Epoch';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 ARMCD :$1.
 ARM :$7.
 TAETORD
 ETCD :$4.
 ELEMENT :$9.
 TABRANCH :$21.
 TATRANS :$74.
 EPOCH :$9.;
datalines4;
ABC-001|TA|A|Drug A|1|SCRN|Screen|Randomized to Drug A||SCREENING
ABC-001|TA|A|Drug A|2|TRTA|Drug A||Proceed to follow-up after 14 days or upon early treatment discontinuation|TREATMENT
ABC-001|TA|A|Drug A|3|FU|Follow-up|||FOLLOW-UP
ABC-001|TA|B|Placebo|1|SCRN|Screen|Randomized to Placebo||SCREENING
ABC-001|TA|B|Placebo|2|PBO|Placebo||Proceed to follow-up after 14 days or upon early treatment discontinuation|TREATMENT
ABC-001|TA|B|Placebo|3|FU|Follow-up|||FOLLOW-UP
;;;;
run;
data TD;
length STUDYID $7
 DOMAIN $2
 TDORDER 8
 TDANCVAR $7
 TDSTOFF $3
 TDTGTPAI $4
 TDMINPAI $4
 TDMAXPAI $4
 TDNUMRPT 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 TDORDER='Sequence of Planned Assessment Schedule'
 TDANCVAR='Anchor Variable Name'
 TDSTOFF='Offset from the Anchor'
 TDTGTPAI='Planned Assessment Interval'
 TDMINPAI='Planned Assessment Interval Minimum'
 TDMAXPAI='Planned Assessment Interval Maximum'
 TDNUMRPT='Maximum Number of Actual Assessments';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 TDORDER
 TDANCVAR :$7.
 TDSTOFF :$3.
 TDTGTPAI :$4.
 TDMINPAI :$4.
 TDMAXPAI :$4.
 TDNUMRPT;
datalines4;
ABC-001|TD|1|ANCH1DT|P0D|P14D|P13D|P15D|2
;;;;
run;
data TE;
length STUDYID $7
 DOMAIN $2
 ETCD $4
 ELEMENT $9
 TESTRL $74
 TEENRL $46
 TEDUR $4;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 ETCD='Element Code'
 ELEMENT='Description of Element'
 TESTRL='Rule for Start of Element'
 TEENRL='Rule for End of Element'
 TEDUR='Planned Duration of Element';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 ETCD :$4.
 ELEMENT :$9.
 TESTRL :$74.
 TEENRL :$46.
 TEDUR :$4.;
datalines4;
ABC-001|TE|FU|Follow-up|End of the treatment element|14 days after start or earlier discontinuation|P14D
ABC-001|TE|PBO|Placebo|First dose of study drug in a treatment epoch, where study drug is Placebo|14 days after start or earlier discontinuation|P14D
ABC-001|TE|SCRN|Screen|Informed consent obtained|First dose or screen failure within 14 days|
ABC-001|TE|TRTA|Drug A|First dose of study drug in a treatment epoch, where study drug is Drug A|14 days after start or earlier discontinuation|P14D
;;;;
run;
data TI;
length STUDYID $7
 DOMAIN $2
 IETESTCD $6
 IETEST $28
 IECAT $9
 TIVERS $1;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 IETESTCD='Incl/Excl Criterion Short Name'
 IETEST='Inclusion/Exclusion Criterion'
 IECAT='Inclusion/Exclusion Category'
 TIVERS='Protocol Criteria Versions';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 IETESTCD :$6.
 IETEST :$28.
 IECAT :$9.
 TIVERS :$1.;
datalines4;
ABC-001|TI|INCL01|Confirmed lung cancer|INCLUSION|1
ABC-001|TI|INCL02|Age 18 to 75 years inclusive|INCLUSION|1
ABC-001|TI|EXCL01|Pregnant or lactating|EXCLUSION|1
;;;;
run;
data TM;
length STUDYID $7
 DOMAIN $2
 MIDSTYPE $18
 TMDEF $79
 TMRPT $1;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 MIDSTYPE='Disease Milestone Type'
 TMDEF='Disease Milestone Definition'
 TMRPT='Disease Milestone Repetition Indicator';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 MIDSTYPE :$18.
 TMDEF :$79.
 TMRPT :$1.;
datalines4;
ABC-001|TM|DIAGNOSIS|Initial diagnosis of type 2 diabetes mellitus by a physician.|N
ABC-001|TM|HYPOGLYCEMIC EVENT|Documented glucose level below 3.9 mmol/L (70 mg/dL), with or without symptoms.|Y
;;;;
run;
data TR;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 TRSEQ 8
 TRLNKID $3
 TRTESTCD $5
 TRTEST $16
 TRORRES $3
 TRORRESU $2
 TRSTRESC $2
 TRSTRESN 8
 TRSTRESU $2
 TRMETHOD $7
 TRLOBXFL $1
 TREVAL $12
 VISITNUM 8
 EPOCH $9
 TRDTC $19
 TRDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 TRSEQ='Sequence Number'
 TRLNKID='Link ID'
 TRTESTCD='Tumor/Lesion Assessment Short Name'
 TRTEST='Tumor/Lesion Assessment Test Name'
 TRORRES='Result or Finding in Original Units'
 TRORRESU='Original Units'
 TRSTRESC='Character Result/Finding in Std Format'
 TRSTRESN='Numeric Result/Finding in Standard Units'
 TRSTRESU='Standard Units'
 TRMETHOD='Method Used to Identify the Tumor/Lesion'
 TRLOBXFL='Last Observation Before Exposure Flag'
 TREVAL='Evaluator'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 TRDTC='Date/Time of Tumor/Lesion Measurement'
 TRDY='Study Day of Tumor/Lesion Measurement';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 TRSEQ
 TRLNKID :$3.
 TRTESTCD :$5.
 TRTEST :$16.
 TRORRES :$3.
 TRORRESU :$2.
 TRSTRESC :$2.
 TRSTRESN
 TRSTRESU :$2.
 TRMETHOD :$7.
 TRLOBXFL :$1.
 TREVAL :$12.
 VISITNUM
 EPOCH :$9.
 TRDTC :$19.
 TRDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(TRDTC) and not missing(_refday) then do; TRDY=input(substr(TRDTC,1,10),yymmdd10.)-_refday; if TRDY>=0 then TRDY=TRDY+1; end;else call missing(TRDY);
datalines4;
ABC-001|TR|ABC-001-001|1|T01|LDIAM|Longest Diameter|2|cm|20|20|mm|CT SCAN|Y|INVESTIGATOR|1|SCREENING|2024-02-28T11:00:00|-1
ABC-001|TR|ABC-001-001|2|T01|LDIAM|Longest Diameter|1.3|cm|13|13|mm|CT SCAN||INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|TR|ABC-001-002|1|T01|LDIAM|Longest Diameter|2|cm|20|20|mm|CT SCAN|Y|INVESTIGATOR|1|SCREENING|2024-02-28T11:00:00|-1
ABC-001|TR|ABC-001-002|2|T01|LDIAM|Longest Diameter|1.9|cm|19|19|mm|CT SCAN||INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|TR|ABC-001-002|3|T01|LDIAM|Longest Diameter|1.8|cm|18|18|mm|CT SCAN||INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|TR|ABC-001-003|1|T01|LDIAM|Longest Diameter|2|cm|20|20|mm|CT SCAN|Y|INVESTIGATOR|1|SCREENING|2024-02-28T11:00:00|-1
ABC-001|TR|ABC-001-003|2|T01|LDIAM|Longest Diameter|1.9|cm|19|19|mm|CT SCAN||INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|TR|ABC-001-003|3|T01|LDIAM|Longest Diameter|1.8|cm|18|18|mm|CT SCAN||INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
ABC-001|TR|ABC-001-004|1|T01|LDIAM|Longest Diameter|2|cm|20|20|mm|CT SCAN|Y|INVESTIGATOR|1|SCREENING|2024-02-28T11:00:00|-1
ABC-001|TR|ABC-001-004|2|T01|LDIAM|Longest Diameter|1.9|cm|19|19|mm|CT SCAN||INVESTIGATOR|4|FOLLOW-UP|2024-03-14T10:00:00|15
ABC-001|TR|ABC-001-004|3|T01|LDIAM|Longest Diameter|1.8|cm|18|18|mm|CT SCAN||INVESTIGATOR|5|FOLLOW-UP|2024-03-28T10:00:00|29
;;;;
run;
data TS;
length STUDYID $7
 DOMAIN $2
 TSSEQ 8
 TSGRPID $4
 TSPARMCD $8
 TSPARM $40
 TSVAL $85
 TSVALNF $2
 TSVALCD $11
 TSVCDREF $8
 TSVCDVER $10;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 TSSEQ='Sequence Number'
 TSGRPID='Group ID'
 TSPARMCD='Trial Summary Parameter Short Name'
 TSPARM='Trial Summary Parameter'
 TSVAL='Parameter Value'
 TSVALNF='Parameter Value Null Flavor'
 TSVALCD='Parameter Value Code'
 TSVCDREF='Name of the Reference Terminology'
 TSVCDVER='Version of the Reference Terminology';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 TSSEQ
 TSGRPID :$4.
 TSPARMCD :$8.
 TSPARM :$40.
 TSVAL :$85.
 TSVALNF :$2.
 TSVALCD :$11.
 TSVCDREF :$8.
 TSVCDVER :$10.;
datalines4;
ABC-001|TS|1||ACTSUB|Actual Number of Subjects|4||||
ABC-001|TS|1||ADAPT|Adaptive Design|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||ADDON|Added on to Existing Treatments|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||AGEMAX|Planned Maximum Age of Subjects|P75Y||||
ABC-001|TS|1||AGEMIN|Planned Minimum Age of Subjects|P18Y||||
ABC-001|TS|1|CUT1|DCUTDESC|Data Cutoff Description|FINAL ANALYSIS||||
ABC-001|TS|1|CUT1|DCUTDTC|Data Cutoff Date|2024-03-28||||
ABC-001|TS|1|A|DOSE|Dose per Administration|250||||
ABC-001|TS|1|A|DOSFRM|Dose Form|TABLET||C42998|CDISC CT|2026-03-27
ABC-001|TS|1|A|DOSFRQ|Dosing Frequency|QD||C25473|CDISC CT|2026-03-27
ABC-001|TS|1|A|DOSU|Dose Units|mg||C28253|CDISC CT|2026-03-27
ABC-001|TS|1||EXTTIND|Extension Trial Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||FCNTRY|Planned Country of Investigational Sites|USA|||ISO 3166|
ABC-001|TS|1||HLTSUBJI|Healthy Subject Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||INDIC|Trial Disease/Condition Indication|Malignant tumor of lung||363358000|SNOMED|2024-03
ABC-001|TS|1||INTMODEL|Intervention Model|PARALLEL||C82639|CDISC CT|2026-03-27
ABC-001|TS|1|A|INTTYPE|Intervention Type|DRUG||C1909|CDISC CT|2026-03-27
ABC-001|TS|1||LENGTH|Trial Length|P28D||||
ABC-001|TS|1||NARMS|Planned Number of Arms|2||||
ABC-001|TS|1||NCOHORT|Number of Groups/Cohorts|2||||
ABC-001|TS|1||OBJPRIM|Trial Primary Objective|Assess safety through day 29.||||
ABC-001|TS|1||OBJSEC|Trial Secondary Objective|Assess change in target lesion diameter at days 15 and 29.||||
ABC-001|TS|1||ONGOSIND|Ongoing Study Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||OUTMSPRI|Primary Outcome Measure|Number of participants with a treatment-emergent adverse event by day 29||||
ABC-001|TS|1|A|PCLAS|Pharmacologic Class|Kinase Inhibitor||N0000175605|MED-RT|2026-11-02
ABC-001|TS|1||PDPSTIND|Pediatric Postmarket Study Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||PDSTIND|Pediatric Study Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||PIPIND|Pediatric Investigation Plan Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||PLANSUB|Planned Number of Subjects|4||||
ABC-001|TS|1||RANDOM|Trial is Randomized|Y||C49488|CDISC CT|2026-03-27
ABC-001|TS|1||RDIND|Rare Disease Indicator|N||C49487|CDISC CT|2026-03-27
ABC-001|TS|1||REGID|Registry Identifier||NA|||
ABC-001|TS|1|A|ROUTE|Route of Administration|ORAL||C38288|CDISC CT|2026-03-27
ABC-001|TS|1||SDTIGVER|SDTM IG Version|3.4||||
ABC-001|TS|1||SDTMVER|SDTM Version|2.0||||
ABC-001|TS|1||SENDTC|Study End Date|2024-03-28||||
ABC-001|TS|1||SEXPOP|Sex of Participants|BOTH||C49636|CDISC CT|2026-03-27
ABC-001|TS|1||SPONSOR|Clinical Study Sponsor|ABC Simulation Laboratory (Fictional)||||
ABC-001|TS|1||SSTDTC|Study Start Date|2024-02-20||||
ABC-001|TS|1||STOPRULE|Study Stop Rules|Pause enrollment and dosing for review after any death during participation.||||
ABC-001|TS|1||STYPE|Study Type|INTERVENTIONAL||C98388|CDISC CT|2026-03-27
ABC-001|TS|1||TBLIND|Trial Blinding Schema|DOUBLE BLIND||C15228|CDISC CT|2026-03-27
ABC-001|TS|1||TCNTRL|Control Type|PLACEBO||C49648|CDISC CT|2026-03-27
ABC-001|TS|1||TDIGRP|Diagnosis Group|Malignant tumor of lung||363358000|SNOMED|2024-03
ABC-001|TS|1||THERAREA|Therapeutic Area|ONCOLOGY||||
ABC-001|TS|1||TINDTP|Trial Intent Type|TREATMENT||C49656|CDISC CT|2026-03-27
ABC-001|TS|1||TITLE|Trial Title|ABC-001: A Simulated Randomized Trial of Drug A or Placebo in Adults with Lung Cancer||||
ABC-001|TS|1||TPHASE|Trial Phase Classification|PHASE II TRIAL||C15601|CDISC CT|2026-03-27
ABC-001|TS|1|A|TRT|Investigational Therapy or Treatment|GEFITINIB||S65743JHBS|UNII|2026-08-04
ABC-001|TS|1||TTYPE|Trial Type|SAFETY||C49667|CDISC CT|2026-03-27
;;;;
run;
data TU;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 TUSEQ 8
 TULNKID $3
 TUTESTCD $8
 TUTEST $20
 TUORRES $13
 TUSTRESC $6
 TULOC $4
 TUMETHOD $7
 TULOBXFL $1
 TUEVAL $12
 VISITNUM 8
 VISIT $9
 EPOCH $9
 TUDTC $10
 TUDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 TUSEQ='Sequence Number'
 TULNKID='Link ID'
 TUTESTCD='Tumor/Lesion ID Short Name'
 TUTEST='Tumor/Lesion ID Test Name'
 TUORRES='Tumor/Lesion ID Result'
 TUSTRESC='Tumor/Lesion ID Result Std. Format'
 TULOC='Location of the Tumor/Lesion'
 TUMETHOD='Method of Identification'
 TULOBXFL='Last Observation Before Exposure Flag'
 TUEVAL='Evaluator'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 TUDTC='Date/Time of Tumor/Lesion Identification'
 TUDY='Study Day of Tumor/Lesion Identification';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 TUSEQ
 TULNKID :$3.
 TUTESTCD :$8.
 TUTEST :$20.
 TUORRES :$13.
 TUSTRESC :$6.
 TULOC :$4.
 TUMETHOD :$7.
 TULOBXFL :$1.
 TUEVAL :$12.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 TUDTC :$10.
 TUDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(TUDTC) and not missing(_refday) then do; TUDY=input(substr(TUDTC,1,10),yymmdd10.)-_refday; if TUDY>=0 then TUDY=TUDY+1; end;else call missing(TUDY);
datalines4;
ABC-001|TU|ABC-001-001|1|T01|TUMIDENT|Tumor Identification|TARGET LESION|TARGET|LUNG|CT SCAN|Y|INVESTIGATOR|1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|TU|ABC-001-002|1|T01|TUMIDENT|Tumor Identification|TARGET LESION|TARGET|LUNG|CT SCAN|Y|INVESTIGATOR|1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|TU|ABC-001-003|1|T01|TUMIDENT|Tumor Identification|TARGET LESION|TARGET|LUNG|CT SCAN|Y|INVESTIGATOR|1|SCREENING|SCREENING|2024-02-28|-1
ABC-001|TU|ABC-001-004|1|T01|TUMIDENT|Tumor Identification|TARGET LESION|TARGET|LUNG|CT SCAN|Y|INVESTIGATOR|1|SCREENING|SCREENING|2024-02-28|-1
;;;;
run;
data TV;
length STUDYID $7
 DOMAIN $2
 VISITNUM 8
 VISIT $9
 VISITDY 8
 ARMCD $1
 ARM $7
 TVSTRL $24;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 VISITDY='Planned Study Day of Visit'
 ARMCD='Planned Arm Code'
 ARM='Description of Planned Arm'
 TVSTRL='Visit Start Rule';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 VISITNUM
 VISIT :$9.
 VISITDY
 ARMCD :$1.
 ARM :$7.
 TVSTRL :$24.;
datalines4;
ABC-001|TV|1|SCREENING|-9|A|Drug A|Start of screening
ABC-001|TV|2|DAY 1|1|A|Drug A|First dose
ABC-001|TV|3|DAY 8|8|A|Drug A|7 days after first dose
ABC-001|TV|4|DAY 15|15|A|Drug A|14 days after first dose
ABC-001|TV|5|DAY 29|29|A|Drug A|28 days after first dose
ABC-001|TV|1|SCREENING|-9|B|Placebo|Start of screening
ABC-001|TV|2|DAY 1|1|B|Placebo|First dose
ABC-001|TV|3|DAY 8|8|B|Placebo|7 days after first dose
ABC-001|TV|4|DAY 15|15|B|Placebo|14 days after first dose
ABC-001|TV|5|DAY 29|29|B|Placebo|28 days after first dose
;;;;
run;
data UR;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 URSEQ 8
 URTESTCD $6
 URTEST $6
 URORRES $4
 URORRESU $2
 URSTRESC $3
 URSTRESN 8
 URSTRESU $2
 URLOC $6
 URLAT $5
 URMETHOD $7
 URLOBXFL $1
 VISITNUM 8
 VISIT $9
 EPOCH $9
 URDTC $19
 URDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 URSEQ='Sequence Number'
 URTESTCD='Short Name of Urinary Test'
 URTEST='Name of Urinary Test'
 URORRES='Result or Finding in Original Units'
 URORRESU='Original Units'
 URSTRESC='Character Result/Finding in Std Format'
 URSTRESN='Numeric Result/Finding in Standard Units'
 URSTRESU='Standard Units'
 URLOC='Location Used for the Measurement'
 URLAT='Laterality'
 URMETHOD='Method of Test or Examination'
 URLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 VISIT='Visit Name'
 EPOCH='Epoch'
 URDTC='Date/Time of Collection'
 URDY='Study Day of Visit/Collection/Exam';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 URSEQ
 URTESTCD :$6.
 URTEST :$6.
 URORRES :$4.
 URORRESU :$2.
 URSTRESC :$3.
 URSTRESN
 URSTRESU :$2.
 URLOC :$6.
 URLAT :$5.
 URMETHOD :$7.
 URLOBXFL :$1.
 VISITNUM
 VISIT :$9.
 EPOCH :$9.
 URDTC :$19.
 URDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(URDTC) and not missing(_refday) then do; URDY=input(substr(URDTC,1,10),yymmdd10.)-_refday; if URDY>=0 then URDY=URDY+1; end;else call missing(URDY);
datalines4;
ABC-001|UR|ABC-001-001|1|LENGTH|Length|12.6|cm|126|126|mm|KIDNEY|LEFT|CT SCAN|Y|1|SCREENING|SCREENING|2024-02-28T10:00:00|-1
ABC-001|UR|ABC-001-001|2|LENGTH|Length|12.6|cm|126|126|mm|KIDNEY|RIGHT|CT SCAN|Y|1|SCREENING|SCREENING|2024-02-28T10:00:00|-1
;;;;
run;
data VS;
length STUDYID $7
 DOMAIN $2
 USUBJID $11
 VSSEQ 8
 VSTESTCD $4
 VSTEST $11
 VSORRES $4
 VSORRESU $1
 VSSTRESC $2
 VSSTRESN 8
 VSSTRESU $1
 VSLOBXFL $1
 VISITNUM 8
 EPOCH $9
 VSDTC $10
 VSDY 8;
label STUDYID='Study Identifier'
 DOMAIN='Domain Abbreviation'
 USUBJID='Unique Subject Identifier'
 VSSEQ='Sequence Number'
 VSTESTCD='Vital Signs Test Short Name'
 VSTEST='Vital Signs Test Name'
 VSORRES='Result or Finding in Original Units'
 VSORRESU='Original Units'
 VSSTRESC='Character Result/Finding in Std Format'
 VSSTRESN='Numeric Result/Finding in Standard Units'
 VSSTRESU='Standard Units'
 VSLOBXFL='Last Observation Before Exposure Flag'
 VISITNUM='Visit Number'
 EPOCH='Epoch'
 VSDTC='Date/Time of Measurements'
 VSDY='Study Day of Vital Signs';
infile datalines dlm='|' dsd truncover;
input STUDYID :$7.
 DOMAIN :$2.
 USUBJID :$11.
 VSSEQ
 VSTESTCD :$4.
 VSTEST :$11.
 VSORRES :$4.
 VSORRESU :$1.
 VSSTRESC :$2.
 VSSTRESN
 VSSTRESU :$1.
 VSLOBXFL :$1.
 VISITNUM
 EPOCH :$9.
 VSDTC :$10.
 VSDY;
length _who $16 _refday 8;
if _n_=1 then do;
 declare hash refs(dataset:'reference_days');
 refs.defineKey('_who'); refs.defineData('_refday'); refs.defineDone();
end;
_who=usubjid;call missing(_refday);
if refs.find() ne 0 then do; put 'ERROR: Unmatched reference ' _who=;abort cancel;end;
drop _who; drop _refday;
if not missing(VSDTC) and not missing(_refday) then do; VSDY=input(substr(VSDTC,1,10),yymmdd10.)-_refday; if VSDY>=0 then VSDY=VSDY+1; end;else call missing(VSDY);
datalines4;
ABC-001|VS|ABC-001-001|1|TEMP|Temperature|98.6|F|37|37|C|Y|1|SCREENING|2024-02-28|-1
ABC-001|VS|ABC-001-002|1|TEMP|Temperature|98.6|F|37|37|C|Y|1|SCREENING|2024-02-28|-1
ABC-001|VS|ABC-001-003|1|TEMP|Temperature|98.6|F|37|37|C|Y|1|SCREENING|2024-02-28|-1
ABC-001|VS|ABC-001-004|1|TEMP|Temperature|98.6|F|37|37|C|Y|1|SCREENING|2024-02-28|-1
;;;;
run;

data LC;
length STUDYID $7 DOMAIN $2 USUBJID $11 LCSEQ 8 LCTESTCD $4 LCTEST $7 LCCAT $9 LCORRES $3 LCORRESU $6 LCORNRLO $1 LCORNRHI $1 LCSTRESC $4 LCSTRESN 8 LCSTRESU $5 LCSTNRLO 8 LCSTNRHI 8 LCNRIND $6 LCSPEC $5 LCLOBXFL $1 VISITNUM 8 EPOCH $9 LCDTC $19 LCDY 8;
set lb(rename=(LBSEQ=LCSEQ LBTESTCD=LCTESTCD LBTEST=LCTEST LBCAT=LCCAT LBORRES=LCORRES LBORRESU=LCORRESU LBORNRLO=LCORNRLO LBORNRHI=LCORNRHI LBSTRESC=LCSTRESC LBSTRESN=LCSTRESN LBSTRESU=_srcunit LBSTNRLO=LCSTNRLO LBSTNRHI=LCSTNRHI LBNRIND=LCNRIND LBSPEC=LCSPEC LBLOBXFL=LCLOBXFL LBDTC=LCDTC LBDY=LCDY));
label LCSTRESU='Standard Units'; if _srcunit ne 'mmol/L' then abort cancel;drop _srcunit; domain='LC';
lcstresn=round(lcstresn*18.0156,0.1);
lcstresc=strip(put(lcstresn,5.1));
lcstresu='mg/dL';
lcstnrlo=round(lcstnrlo*18.0156,0.1);
lcstnrhi=round(lcstnrhi*18.0156,0.1);
run;
proc sql noprint;
 select min(substr(rficdtc,1,10)), max(substr(rfpendtc,1,10)), count(*) into :s0 trimmed,:s1 trimmed,:enr trimmed from dm where not missing(armcd);
 select count(distinct armcd) into :arms trimmed from ta;
 create table scores as select usubjid,visitnum,sum(qsstresn) as score from qsph where missing(qsdrvfl) group by usubjid,visitnum having count(distinct qstestcd)=9;
 create table peaks as select studyid, usubjid, max(pcstresn) as peak from pc where missing(poolid) group by studyid, usubjid;
 create table flag as select a.usubjid, a.aeseq from ae a,dm d where a.usubjid=d.usubjid and d.rfxstdtc<=a.aestdtc and a.aestdtc<=d.rfpendtc;
quit;
proc sort data=qsph;by usubjid visitnum qsseq;run; data qsph;merge qsph(in=a) scores(in=b);by usubjid visitnum;if a ne b then abort cancel; if qsdrvfl='Y' then do;qsstresn=score;qsstresc=strip(put(qsstresn,best.));end;drop score;run;
data ts;set ts;
 select(tsparmcd);
 when('ACTSUB')tsval="&enr";when('NARMS')tsval="&arms";
 when('SSTDTC')tsval="&s0";when('SENDTC')tsval="&s1";
 otherwise;
 end;
run;
proc sort data=pp;by studyid usubjid;run;
data pp;merge pp(in=a) peaks(in=b);by studyid usubjid;
 if a ne b or missing(peak) then do;put 'ERROR: unmatched CMAX'; abort cancel;end;
 ppstresn=peak;ppstresc=strip(put(peak,best.));pporres=ppstresc;drop peak;
run;
data suppae;merge suppae(in=a) flag(in=b);by usubjid;
 if a ne b or input(idvarval,8.) ne aeseq then do;put 'ERROR: inconsistent TEAE key';abort cancel;end;

 qval='Y';drop aeseq;
run;
%macro verify(t,n,cond);
 proc sql noprint;select count(*) into :got trimmed from &t where &cond;quit;
 %if &got ne &n %then %do; %put ERROR: &t &cond expected &n observed &got; %abort cancel; %end;
 %put PASS &t &cond &got;
%mend;
%verify(dm,4,(not missing(armcd)))
%verify(ds,6,(dscat='DISPOSITION EVENT'))
%verify(ds,6,(dsdecod='INFORMED CONSENT OBTAINED'))
%verify(pp,1,(ppstresn=5))
%verify(pp,1,(ppstresn=3))
%verify(suppae,1,(qval='Y'))
%verify(lc,1,(lcstresn=63.1))
%verify(qsph,2,(qsdrvfl='Y' and qsstresn=9))
%verify(mi,1,(mistresn=190 and missing(mistresu) and midrvfl='Y' and missing(miorres)))
%verify(mi,4,(mistresu='%' and not missing(miorres)))
%verify(be,2,(bedy=1 and bestdy=1))
%verify(dm,6,(missing(actarmud)))
%verify(pc,1,(poolid='P1' and missing(usubjid)))
%verify(pooldef,2,(poolid='P1' and not missing(usubjid)))
%verify(pp,2,(pptptref='DAY 1 DOSE' and ppstint='PT0H' and ppenint='PT4H'))
%verify(ts,1,(tsparmcd='SSTDTC' and tsval='2024-02-20'))
%verify(ts,1,(tsparmcd='ACTSUB' and tsval='4'))
%verify(DM,6,(1=1))
libname xp xport "ABC001/dm.xpt";
data xp.DM(label="Demographics");set DM;run;
libname xp clear;
%verify(PC,7,(1=1))
libname xp xport "ABC001/pc.xpt";
data xp.PC(label="Pharmacokinetics Concentrations");set PC;run;
libname xp clear;
%verify(POOLDEF,2,(1=1))
libname xp xport "ABC001/pooldef.xpt";
data xp.POOLDEF(label="Pool Definition");set POOLDEF;run;
libname xp clear;
%verify(QSCG,1,(1=1))
libname xp xport "ABC001/qscg.xpt";
data xp.QSCG(label="Questionnaires");set QSCG;run;
libname xp clear;
%verify(QSPH,20,(1=1))
libname xp xport "ABC001/qsph.xpt";
data xp.QSPH(label="Questionnaires");set QSPH;run;
libname xp clear;
%verify(QSPI,1,(1=1))
libname xp xport "ABC001/qspi.xpt";
data xp.QSPI(label="Questionnaires");set QSPI;run;
libname xp clear;
%verify(QSSW,2,(1=1))
libname xp xport "ABC001/qssw.xpt";
data xp.QSSW(label="Questionnaires");set QSSW;run;
libname xp clear;
%verify(RP,3,(1=1))
libname xp xport "ABC001/rp.xpt";
data xp.RP(label="Reproductive System Findings");set RP;run;
libname xp clear;
%verify(SS,4,(1=1))
libname xp xport "ABC001/ss.xpt";
data xp.SS(label="Subject Status");set SS;run;
libname xp clear;
%verify(TA,6,(1=1))
libname xp xport "ABC001/ta.xpt";
data xp.TA(label="Trial Arms");set TA;run;
libname xp clear;
%verify(TD,1,(1=1))
libname xp xport "ABC001/td.xpt";
data xp.TD(label="Trial Disease Assessments");set TD;run;
libname xp clear;
%verify(TE,4,(1=1))
libname xp xport "ABC001/te.xpt";
data xp.TE(label="Trial Elements");set TE;run;
libname xp clear;
%verify(TS,50,(1=1))
libname xp xport "ABC001/ts.xpt";
data xp.TS(label="Trial Summary");set TS;run;
libname xp clear;
%verify(TV,10,(1=1))
libname xp xport "ABC001/tv.xpt";
data xp.TV(label="Trial Visits");set TV;run;
libname xp clear;
%verify(UR,2,(1=1))
libname xp xport "ABC001/ur.xpt";
data xp.UR(label="Urinary System Findings");set UR;run;
libname xp clear;
%verify(AE,1,(1=1))
libname xp xport "ABC001/ae.xpt";
data xp.AE(label="Adverse Events");set AE;run;
libname xp clear;
%verify(AG,2,(1=1))
libname xp xport "ABC001/ag.xpt";
data xp.AG(label="Procedure Agents");set AG;run;
libname xp clear;
%verify(BE,2,(1=1))
libname xp xport "ABC001/be.xpt";
data xp.BE(label="Biospecimen Events");set BE;run;
libname xp clear;
%verify(BS,2,(1=1))
libname xp xport "ABC001/bs.xpt";
data xp.BS(label="Biospecimen Findings");set BS;run;
libname xp clear;
%verify(CE,1,(1=1))
libname xp xport "ABC001/ce.xpt";
data xp.CE(label="Clinical Events");set CE;run;
libname xp clear;
%verify(CM,1,(1=1))
libname xp xport "ABC001/cm.xpt";
data xp.CM(label="Concomitant/Prior Medications");set CM;run;
libname xp clear;
%verify(CO,1,(1=1))
libname xp xport "ABC001/co.xpt";
data xp.CO(label="Comments");set CO;run;
libname xp clear;
%verify(CP,1,(1=1))
libname xp xport "ABC001/cp.xpt";
data xp.CP(label="Cell Phenotype Findings");set CP;run;
libname xp clear;
%verify(CV,1,(1=1))
libname xp xport "ABC001/cv.xpt";
data xp.CV(label="Cardiovascular System Findings");set CV;run;
libname xp clear;
%verify(DA,1,(1=1))
libname xp xport "ABC001/da.xpt";
data xp.DA(label="Product Accountability");set DA;run;
libname xp clear;
%verify(DD,1,(1=1))
libname xp xport "ABC001/dd.xpt";
data xp.DD(label="Death Details");set DD;run;
libname xp clear;
%verify(DS,16,(1=1))
libname xp xport "ABC001/ds.xpt";
data xp.DS(label="Disposition");set DS;run;
libname xp clear;
%verify(DV,1,(1=1))
libname xp xport "ABC001/dv.xpt";
data xp.DV(label="Protocol Deviations");set DV;run;
libname xp clear;
%verify(EC,56,(1=1))
libname xp xport "ABC001/ec.xpt";
data xp.EC(label="Exposure as Collected");set EC;run;
libname xp clear;
%verify(EG,8,(1=1))
libname xp xport "ABC001/eg.xpt";
data xp.EG(label="ECG Test Results");set EG;run;
libname xp clear;
%verify(EX,56,(1=1))
libname xp xport "ABC001/ex.xpt";
data xp.EX(label="Exposure");set EX;run;
libname xp clear;
%verify(FA,1,(1=1))
libname xp xport "ABC001/fa.xpt";
data xp.FA(label="Findings About Events or Interventions");set FA;run;
libname xp clear;
%verify(FT,2,(1=1))
libname xp xport "ABC001/ft.xpt";
data xp.FT(label="Functional Tests");set FT;run;
libname xp clear;
%verify(GF,1,(1=1))
libname xp xport "ABC001/gf.xpt";
data xp.GF(label="Genomics Findings");set GF;run;
libname xp clear;
%verify(HO,2,(1=1))
libname xp xport "ABC001/ho.xpt";
data xp.HO(label="Healthcare Encounters");set HO;run;
libname xp clear;
%verify(IE,2,(1=1))
libname xp xport "ABC001/ie.xpt";
data xp.IE(label="Inclusion/Exclusion Criteria Not Met");set IE;run;
libname xp clear;
%verify(IS,1,(1=1))
libname xp xport "ABC001/is.xpt";
data xp.IS(label="Immunogenicity Specimen Assessments");set IS;run;
libname xp clear;
%verify(LB,19,(1=1))
libname xp xport "ABC001/lb.xpt";
data xp.LB(label="Laboratory Test Results");set LB;run;
libname xp clear;
%verify(MB,1,(1=1))
libname xp xport "ABC001/mb.xpt";
data xp.MB(label="Microbiology Specimen");set MB;run;
libname xp clear;
%verify(MH,1,(1=1))
libname xp xport "ABC001/mh.xpt";
data xp.MH(label="Medical History");set MH;run;
libname xp clear;
%verify(MI,5,(1=1))
libname xp xport "ABC001/mi.xpt";
data xp.MI(label="Microscopic Findings");set MI(drop=MIDRVFL);run;
libname xp clear;
%verify(MK,1,(1=1))
libname xp xport "ABC001/mk.xpt";
data xp.MK(label="Musculoskeletal System Findings");set MK;run;
libname xp clear;
%verify(ML,1,(1=1))
libname xp xport "ABC001/ml.xpt";
data xp.ML(label="Meal Data");set ML;run;
libname xp clear;
%verify(MS,1,(1=1))
libname xp xport "ABC001/ms.xpt";
data xp.MS(label="Microbiology Susceptibility");set MS;run;
libname xp clear;
%verify(NV,1,(1=1))
libname xp xport "ABC001/nv.xpt";
data xp.NV(label="Nervous System Findings");set NV;run;
libname xp clear;
%verify(OE,2,(1=1))
libname xp xport "ABC001/oe.xpt";
data xp.OE(label="Ophthalmic Examinations");set OE;run;
libname xp clear;
%verify(OI,7,(1=1))
libname xp xport "ABC001/oi.xpt";
data xp.OI(label="Non-host Organism Identifiers");set OI;run;
libname xp clear;
%verify(PE,1,(1=1))
libname xp xport "ABC001/pe.xpt";
data xp.PE(label="Physical Examination");set PE;run;
libname xp clear;
%verify(PP,2,(1=1))
libname xp xport "ABC001/pp.xpt";
data xp.PP(label="Pharmacokinetics Parameters");set PP(drop=PPTPTREF);run;
libname xp clear;
%verify(PR,1,(1=1))
libname xp xport "ABC001/pr.xpt";
data xp.PR(label="Procedures");set PR;run;
libname xp clear;
%verify(RE,2,(1=1))
libname xp xport "ABC001/re.xpt";
data xp.RE(label="Respiratory System Findings");set RE;run;
libname xp clear;
%verify(RELREC,12,(1=1))
libname xp xport "ABC001/relrec.xpt";
data xp.RELREC(label="Related Records");set RELREC;run;
libname xp clear;
%verify(RELSPEC,3,(1=1))
libname xp xport "ABC001/relspec.xpt";
data xp.RELSPEC(label="Related Specimens");set RELSPEC;run;
libname xp clear;
%verify(RELSUB,6,(1=1))
libname xp xport "ABC001/relsub.xpt";
data xp.RELSUB(label="Related Subjects");set RELSUB;run;
libname xp clear;
%verify(RS,7,(1=1))
libname xp xport "ABC001/rs.xpt";
data xp.RS(label="Disease Response and Clin Classification");set RS;run;
libname xp clear;
%verify(SC,1,(1=1))
libname xp xport "ABC001/sc.xpt";
data xp.SC(label="Subject Characteristics");set SC;run;
libname xp clear;
%verify(SE,14,(1=1))
libname xp xport "ABC001/se.xpt";
data xp.SE(label="Subject Elements");set SE;run;
libname xp clear;
%verify(SM,2,(1=1))
libname xp xport "ABC001/sm.xpt";
data xp.SM(label="Subject Disease Milestones");set SM;run;
libname xp clear;
%verify(SR,2,(1=1))
libname xp xport "ABC001/sr.xpt";
data xp.SR(label="Skin Response");set SR;run;
libname xp clear;
%verify(SU,1,(1=1))
libname xp xport "ABC001/su.xpt";
data xp.SU(label="Substance Use");set SU;run;
libname xp clear;
%verify(SUPPCE,1,(1=1))
libname xp xport "ABC001/suppce.xpt";
data xp.SUPPCE(label="Supplemental Qualifiers for CE");set SUPPCE;run;
libname xp clear;
%verify(SUPPCM,1,(1=1))
libname xp xport "ABC001/suppcm.xpt";
data xp.SUPPCM(label="Supplemental Qualifiers for CM");set SUPPCM;run;
libname xp clear;
%verify(SUPPHO,1,(1=1))
libname xp xport "ABC001/suppho.xpt";
data xp.SUPPHO(label="Supplemental Qualifiers for HO");set SUPPHO;run;
libname xp clear;
%verify(SUPPOE,2,(1=1))
libname xp xport "ABC001/suppoe.xpt";
data xp.SUPPOE(label="Supplemental Qualifiers for OE");set SUPPOE;run;
libname xp clear;
%verify(SV,21,(1=1))
libname xp xport "ABC001/sv.xpt";
data xp.SV(label="Subject Visits");set SV;run;
libname xp clear;
%verify(TI,3,(1=1))
libname xp xport "ABC001/ti.xpt";
data xp.TI(label="Trial Inclusion/Exclusion Criteria");set TI;run;
libname xp clear;
%verify(TM,2,(1=1))
libname xp xport "ABC001/tm.xpt";
data xp.TM(label="Trial Disease Milestones");set TM;run;
libname xp clear;
%verify(TR,11,(1=1))
libname xp xport "ABC001/tr.xpt";
data xp.TR(label="Tumor/Lesion Results");set TR;run;
libname xp clear;
%verify(TU,4,(1=1))
libname xp xport "ABC001/tu.xpt";
data xp.TU(label="Tumor/Lesion Identification");set TU;run;
libname xp clear;
%verify(VS,4,(1=1))
libname xp xport "ABC001/vs.xpt";
data xp.VS(label="Vital Signs");set VS;run;
libname xp clear;
%verify(SUPPAE,1,(1=1))
libname xp xport "ABC001/suppae.xpt";
data xp.SUPPAE(label="Supplemental Qualifiers for AE");set SUPPAE;run;
libname xp clear;
%verify(LC,19,(1=1))
libname xp xport "ABC001/lc.xpt";
data xp.LC(label="Laboratory Results in Conventional Units");set LC;run;
libname xp clear;
%put TESTEND &=syscc;
