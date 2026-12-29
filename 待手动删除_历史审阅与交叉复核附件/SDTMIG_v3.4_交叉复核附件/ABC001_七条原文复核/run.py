"""Run from the ABC-001 review directory. Outputs always go to a new temporary folder."""
import argparse
import tempfile
from pathlib import Path
import subprocess as sp
import re,shutil
import qc135
base=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--sas',type=Path,default=Path('D:/Program Files/SASHome/SASFoundation/9.4/sas.exe'))
ap.add_argument('--components',type=Path,default=Path('D:/Program Files (x86)/Pinnacle 21 Community/resources/app.asar.unpacked/components'))
ap.add_argument('--configs',type=Path,default=Path.home()/'Documents/Pinnacle 21 Community/configs')
ap.add_argument('--sas-only',action='store_true')
args=ap.parse_args()
wd=Path(tempfile.mkdtemp(prefix='abc001-'))
out=wd/'ABC001';out.mkdir()
print(wd,flush=True)
for n in ('define.xml','acrf.pdf','csdrg.pdf'):shutil.copyfile(base/'ABC001'/n,out/n)
sas=args.sas
p=sp.run([sas,'-config',sas.parent/'nls/u8/sasv9.cfg','-sysin',base/'sim.sas','-log',wd/'sim.log','-print',wd/'sim.lst','-rsasuser','-noterminal','-nosplash','-noautoexec','-encoding','utf-8'],cwd=wd,creationflags=sp.CREATE_NO_WINDOW,timeout=300)
s=(wd/'sim.log').read_text(encoding='utf-8-sig')
if p.returncode or len(re.findall('^PASS ',s,re.M))!=89 or 'TESTEND SYSCC=0'not in s:raise RuntimeError(wd/'sim.log')
if qc135.audit(out)!=qc135.audit(base/'ABC001'):raise ValueError('Data differ. Review the new outputs before applying the supplied metadata.')
if not args.sas_only:
 for mode in ('SDTM','DEFINE'):
  sdtm=mode=='SDTM'
  ver='3.4'if sdtm else '2.1'
  cfg=args.configs
  name=('SDTM-IG 3.4' if sdtm else 'Define-XML 2.1')+' (FDA).xml'
  report=wd/(mode+'.xlsx')
  opts=['--standard='+mode,'--standard.version='+ver,'--engine.version=2508.1','--engine.folder='+str(cfg/'lib'),'--config='+str(cfg/'2508.1'/name),'--source.define='+str(out/'define.xml'),'--report='+str(report),'--cdisc.ct.sdtm.version=2026-03-27','--download.config=false']
  if sdtm:opts+=['--source.sdtm='+str(out),'--source.format=XPORT']
  p=sp.run([args.components/'java64/bin/java.exe','-jar',args.components/'lib/p21-client-1.0.9.jar']+opts,cwd=wd,creationflags=sp.CREATE_NO_WINDOW,capture_output=True,timeout=360)
  raw=p.stdout+p.stderr
  (wd/(mode+'.log')).write_bytes(raw)
  if not report.exists() or b'Validation: Process completed.' not in raw:raise RuntimeError(mode+' process did not complete')
  print(mode,'return code',p.returncode,'inspect',report)


