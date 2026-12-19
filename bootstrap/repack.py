"""Reproduce the 0.10.2 baseline. All assets, resources and DEX come from the user's signed 0.10.1."""
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_STORED, ZIP_DEFLATED
import sys, subprocess, tempfile
base = Path(__file__).resolve().parent
app = base.parent/'app/src/main'
new_id = 'com.secrets_of_meditation.app.restore'
old_id = 'com.secrets_of_meditation.app.preview'
def bundle(jar,out):
    with tempfile.TemporaryDirectory() as d:
        temp = Path(d)
        manifest = (app/'AndroidManifest.xml').read_text().replace('<manifest ',f'<manifest package="{new_id}" ')
        (temp/'AndroidManifest.xml').write_text(manifest)
        subprocess.run(['aapt2','compile','--dir',str(app/'res'),'-o',str(temp/'res.zip')],check=True)
        subprocess.run(['aapt2','link','-I',jar,'--manifest',str(temp/'AndroidManifest.xml'),'--min-sdk-version','26','--target-sdk-version','35','--version-code','24','--version-name','0.10.2','-o',str(temp/'link.zip'),str(temp/'res.zip')],check=True)
        with ZipFile(temp/'link.zip') as pkg, ZipFile(temp/'unsigned.zip','w') as new:
            # Use fixed ZIP timestamps so a fresh clone has the same release bytes.
            def add(name, data, method=ZIP_STORED):
                new.writestr(ZipInfo(name), data, compress_type=method)
            add('AndroidManifest.xml',pkg.read('AndroidManifest.xml'),ZIP_DEFLATED)
            old=(base/'resources.arsc').read_bytes()
            assert old.count(old_id.encode('utf-16le'))==1 and len(old_id)==len(new_id)
            add('resources.arsc',old.replace(old_id.encode('utf-16le'),new_id.encode('utf-16le')))
            for src in [base/'res',app/'assets']:
                for f in sorted(src.rglob('*')):
                    if f.is_file():
                        add(f.relative_to(src.parent).as_posix(),f.read_bytes(),ZIP_DEFLATED if f.suffix in ('.xml','.js','.css','.html') else ZIP_STORED)
            add('classes.dex',(base/'classes.dex').read_bytes(),ZIP_DEFLATED)
        subprocess.run(['zipalign','-f','4',str(temp/'unsigned.zip'),out],check=True)
if __name__=='__main__':bundle(*sys.argv[1:])
