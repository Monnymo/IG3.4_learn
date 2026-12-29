from pathlib import Path
import sys,struct,collections
from datetime import date
from xml.etree import ElementTree as et
D='http://www.cdisc.org/ns/def/v2.1'
def attr(a):return '{'+D+'}'+a
def xpt(f):
 b=f.read_bytes()
 n=int(b[614:618]); key=f.stem.upper()
 lab=b[512:552].decode().strip()
 data0=(640+n*140+79)//80*80+80
 cols={};off=0
 for i in range(n):
  t,_,width,idx,name,l=struct.unpack_from('>hhhh8s40s',b,640+i*140)
  name=name.decode().strip();l=l.decode().strip()
  cols[name]=dict(type=t,len=width,label=l,offset=off,values=[])
  off+=width
 for j in range(data0,len(b)-off+1,off):
  row=b[j:j+off]
  if not row.strip():continue
  for n,r in cols.items():
   t=row[r['offset']:r['offset']+r['len']]
   if r['type']==2:v=t.decode('utf8').rstrip()
   elif t[0]==46 and not any(t[1:]):v=''
   else:
    x=(1 if t[0]<128 else -1)*16.0**((t[0]&127)-64)*int.from_bytes(t[1:],'big')/(256**(len(t)-1))
    v=format(x,'.14g')
   r['values'].append(v)
 return lab,cols


def audit(out):
 z=et.parse(str(out/'define.xml'))
 igs=z.findall('.//{*}ItemGroupDef')
 names=[g.get('Name')for g in igs]
 assert {x.stem.upper()for x in out.glob('*.xpt')}==set(names)and len(names)==72
 items={i.get('OID'):i for i in z.findall('.//{*}ItemDef')}
 links={i.get('ID'):i.get('{http://www.w3.org/1999/xlink}href')for i in z.findall('.//{*}leaf')}
 assert all((out/v).exists()for v in links.values())
 rows={};cnt=0;qsmeta=[]
 for g in igs:
  k=g.get('Name')
  f=out/links[g.get(attr('ArchiveLocationID'))]
  assert f.stem.upper()==k
  label,c=xpt(f)
  assert label==g.find('.//{*}TranslatedText').text,k
  rr=[dict(zip(c,t))for t in zip(*(v['values']for v in c.values()))]
  rows[k]=rr;cnt+=len(c)
  refs=g.findall('{*}ItemRef')
  assert [r.get('ItemOID')for r in refs]==['IT.'+k+'.'+v for v in c],k
  if k.startswith('QS'):qsmeta.append([(k1,v['type'],v['len'],v['label']) for k1,v in c.items()])
  for ref,v in zip(refs,c):
   it=items[ref.get('ItemOID')]
   assert it.find('.//{*}TranslatedText').text==c[v]['label'],(k,v)
   assert (ref.get(attr('HasNoData'))=='Yes')==(not any(c[v]['values'])),(k,v)
   assert (it.get('DataType')in ('integer','float'))==(c[v]['type']==1),(k,v)
   if it.get('DataType')=='text':assert int(it.get('Length'))==c[v]['len'],(k,v)
  keys=[r.get('ItemOID').split('.')[2]for r in refs if r.get('KeySequence')]
  assert len(set(tuple(r[v]for v in keys)for r in rr))==len(rr),(k,keys)
 assert all(m==qsmeta[0]for m in qsmeta)
 dm={r['USUBJID']:r for r in rows['DM']}
 ts={r['TSPARMCD']:r for r in rows['TS']}
 assert len(dm)==6 and len(ts)==len(rows['TS'])==50
 assert all(bool(r['TSVAL'])!=bool(r['TSVALNF']) for r in ts.values())
 assert all(not r['TSVALCD'] or r['TSVCDREF'] for r in ts.values())
 ids={i for i,r in dm.items() if r['ARMCD']}
 assert len(ids)==int(ts['ACTSUB']['TSVAL'])==4
 assert ts['SSTDTC']['TSVAL']==min(dm[i]['RFICDTC'][:10]for i in ids)
 assert ts['SENDTC']['TSVAL']==max(dm[i]['RFPENDTC'][:10]for i in ids)
 assert int(ts['NARMS']['TSVAL'])==len(set(r['ARMCD']for r in rows['TA']))
 assert ts['SDTMVER']['TSVAL']=='2.0' and ts['SDTIGVER']['TSVAL']=='3.4'
 def subj(k,i):return [r for r in rows[k] if r.get('USUBJID')==i]
 for i,person in dm.items():
  a=subj('SE',i);ex=subj('EX',i);ec=subj('EC',i)
  assert all(b['SEENDTC']==c['SESTDTC']for b,c in zip(a,a[1:]))
  assert a[0]['SESTDTC']==person['RFICDTC'] and a[-1]['SEENDTC']==person['RFPENDTC']
  assert any(r['DSDECOD']=='INFORMED CONSENT OBTAINED'and r['DSSTDTC']==person['RFICDTC']for r in subj('DS',i))

  assert any(r['DSCAT']=='DISPOSITION EVENT'and r['DSSTDTC']==person['RFPENDTC']for r in subj('DS',i))
  if i not in ids:
   assert not ex and not ec and subj('IE',i) and not person['RFSTDTC']
   continue
  if person['ACTARMCD']:
   assert [r['ETCD'] for r in a]==[r['ETCD']for r in rows['TA']if r['ARMCD']==person['ACTARMCD']]
  else:assert person['ACTARMUD'] and any(r['ETCD']=='UNPLAN' for r in a)
  assert len(ex)==len(ec)==14
  assert ex[0]['EXSTDTC']==person['RFXSTDTC']and ex[-1]['EXENDTC']==person['RFXENDTC']
  assert all(r['ECTRT']==s['EXTRT']and r['ECSTDTC']==s['EXSTDTC']and float(s['EXDOSE'])==(250 if r['ECTRT']=='DRUG A'else 0) for r,s in zip(ec,ex))
  for k in ['EG','VS','LB']:
   assert any(r[k+'LOBXFL']=='Y' and r[k+'DTC']<person['RFXSTDTC'] for r in subj(k,i))
  if person['DTHFL']:assert subj('DD',i) and person['DTHDTC']==person['RFPENDTC']
 for k,rr in rows.items():
  for r in rr:
   assert r['STUDYID']=='ABC-001'
   i=r.get('USUBJID')
   if i:
    assert i in dm
    if r.get('VISITNUM'):
     assert any(v['VISITNUM']==r['VISITNUM']and v['VISIT']==r.get('VISIT',v['VISIT']) for v in subj('SV',i)),(k,i)
    ref=dm[i]['RFSTDTC'][:10]
    for v,y in r.items():
     if v.endswith('DY')and v!='VISITDY'and v[:-1]+'TC'in r:
      dd=r[v[:-1]+'TC'][:10]
      if not dd or not ref:assert not y,(k,v,y)
      else:
       dif=(date.fromisoformat(dd)-date.fromisoformat(ref)).days
       assert str(dif+(dif>=0))==y,(k,v,y)
   if k.startswith('SUPP')or k=='RELREC' and i:
    assert any(parent[r['IDVAR']]==r['IDVARVAL']for parent in subj(r['RDOMAIN'],i)),(k,r)
   if k=='RELSUB':assert r['RSUBJID']in dm and any(x['RSUBJID']==i for x in subj(k,r['RSUBJID']))
 for r in rows['PP']:
  picks=[float(x['PCSTRESN'])for x in subj('PC',r['USUBJID']) if x['PCSTRESN']and not x['POOLID']]
  assert max(picks)==float(r['PPSTRESN'])
 for r in rows['PC']:
  if r['POOLID']:
   members=[x['USUBJID']for x in rows['POOLDEF']if x['POOLID']==r['POOLID']]
   assert not r['USUBJID'] and len(members)==2
   assert float(r['PCSTRESN'])==sum(float(x['PCSTRESN'])for x in rows['PC']if x['USUBJID']in members and x['PCTPTNUM']==r['PCTPTNUM'])/2
 for r in rows['TR']:assert any(x['TULNKID']==r['TRLNKID']for x in subj('TU',r['USUBJID']))
 assert len(rows['LC'])==len(rows['LB'])==19
 for a,b in zip(rows['LB'],rows['LC']):
  assert a['USUBJID']==b['USUBJID']and a['LBSEQ']==b['LCSEQ'] and a['LBORRES']==b['LCORRES']and b['LCSTRESU']=='mg/dL'
  assert float(b['LCSTRESC'])==float(b['LCSTRESN'])
  for v in ['STRESN','STNRLO','STNRHI']:assert round(float(a['LB'+v])*18.0156,1)==float(b['LC'+v])
 print('OK',len(rows),'datasets',sum(len(v)for v in rows.values()),'records',cnt,'columns',len(ts),'TS parameters')
 return rows
if __name__=='__main__':audit(Path(sys.argv[1]if len(sys.argv)>1 else 'ABC001'))


