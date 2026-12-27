"""Render only the 0.12.0 takes in isolation, then install and inventory them."""
from pathlib import Path
import csv
import hashlib
import json
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
assets = root / "app/src/main/assets"
reference = root / "docs/audio"
script = root / "notes/voice-0.12.0.json"
lines = json.loads(script.read_text())
inventory = reference / "inventory.csv"
catalogue = reference / "voice-text.json"
with inventory.open(newline="") as stream:
    header, *rows = csv.reader(stream)
records = {row[0]:row for row in rows}
texts = json.loads(catalogue.read_text())

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def verify():
    for key, line in lines.items():
        path = assets / (key+".ogg")
        if (key not in records or not path.exists() or texts.get(key)!=line
                or records[key][5:]!=[script.stem,line] or digest(path)!=records[key][4]):
            sys.exit(f"Missing or outdated {key}. Run python3 tools/voice012.py first.")

if sys.argv[1:] == ["--check"]:
    verify()
    sys.exit()

for key in lines:
    path = assets / (key+".ogg")
    if path.exists() and (key not in records or digest(path)!=records[key][4]):
        sys.exit(f"Uncatalogued local edit in {path}")
with tempfile.TemporaryDirectory() as folder:
    tmp = Path(folder)
    for name in ("models.py","generate.py","offline.py"):
        shutil.copyfile(root/"tools"/name,tmp/name)
    subprocess.run([sys.executable,tmp/"generate.py",root/"tools/models",script],check=True)
    for key, line in lines.items():
        target = tmp/(key+".ogg")
        subprocess.run(["ffmpeg","-v","error","-i",tmp/"clips"/(key+".wav"),
                        "-ac","1","-ar","24000","-c:a","libopus","-application","voip",
                        "-b:a","32k","-vbr","on","-map_metadata","-1",target],check=True)
    for key,line in lines.items():
        target = tmp/(key+".ogg")
        pcm = subprocess.check_output(["ffmpeg","-v","error","-i",target,"-ar","48000",
                                       "-ac","1","-f","s16le","-"])
        seconds = len(pcm)/96000
        if not 0 < seconds < 20:
            sys.exit(f"Check duration of {key}")
        records[key]=[key,"speech",f"{seconds:.3f}",target.stat().st_size,digest(target),script.stem,line]
        texts[key]=line
    for key in lines:
        shutil.copyfile(tmp/(key+".ogg"),assets/(key+".ogg"))
with inventory.open("w",newline="") as stream:
    writer=csv.writer(stream,lineterminator="\n")
    writer.writerow(header)
    writer.writerows(records[key] for key in sorted(records))
catalogue.write_text(json.dumps(texts,ensure_ascii=False,indent=2,sort_keys=True)+"\n")
verify()
