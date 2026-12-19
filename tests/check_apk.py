"""Check the preservation APK against the original signed 0.10.1."""
import hashlib, re, subprocess, sys
from pathlib import Path
from zipfile import ZipFile, ZIP_STORED

a, b = map(Path, sys.argv[1:3])
def check(cond, name):
    if not cond:
        raise SystemExit('Mismatch: '+name)

def read_manifest(apk):
    text = subprocess.check_output(['aapt2','dump','xmltree',str(apk),'--file','AndroidManifest.xml'],text=True)
    return re.sub('line=[0-9]+','line=',text)

def content(f):
    names=f.namelist()
    check(len(set(names))==len(names) and not f.testzip(),'ZIP integrity')
    return {n for n in names if not n.startswith('META-INF/') and n not in ['AndroidManifest.xml','resources.arsc']}

check(hashlib.sha256(a.read_bytes()).hexdigest()=='841a9af080de340a3c6ec3efa1f07897dd7e6c37b39d7f68a303331fc0b23e8f','original APK')
for apk in [a,b]:
    subprocess.run(['apksigner','verify',str(apk)],check=True)
subprocess.run(['zipalign','-c','4',str(b)],check=True)
old_id = 'com.secrets_of_meditation.app.preview'
new_id = 'com.secrets_of_meditation.app.restore'
manifest=(read_manifest(a).replace(old_id,new_id)
          .replace('0.10.1','0.10.2').replace('0x0101021b)=22','0x0101021b)=24'))
check(manifest==read_manifest(b),'manifest')
badging=subprocess.check_output(['aapt2','dump','badging',str(b)],text=True)
check(re.search(r"^launchable-activity: .*?label='Meditation'(?: |$)",badging,re.M),'launcher name')
check("application-label:'Secrets of Meditation'" in badging,'application name')
with ZipFile(a) as old, ZipFile(b) as new:
    files=content(old)
    check(files==content(new),'entries')
    for n in sorted(files):
        check(old.read(n)==new.read(n),n)
        if n.endswith('.ogg'):
            check(new.getinfo(n).compress_type==ZIP_STORED,'audio storage '+n)
    table=old.read('resources.arsc').replace(old_id.encode('utf-16le'),new_id.encode('utf-16le'))
    check(table==new.read('resources.arsc'),'resource IDs')
    print('Identical files:',len(files))
    for label,pat in [('Audio',r'assets/.*\.ogg$'),('Interface',r'assets/ui/'),('Android resources',r'res/'),('Compiled program',r'classes.dex')]:
        print(label,sum(1 for n in files if re.match(pat,n)))
    print('DEX SHA256',hashlib.sha256(new.read('classes.dex')).hexdigest())
print('Signatures, alignment, package change, label, versions, permissions and resource IDs passed.')
