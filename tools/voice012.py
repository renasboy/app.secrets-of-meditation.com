"""Render the 0.12.0 takes or the 0.13.0 selection (--013) in isolation, then install and inventory them."""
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
sources = dict.fromkeys(lines,script.stem)
short_rub = "Gently rub your palms against each other."
current = "--013" in sys.argv
if current:
    # These three short masters already ship in a clean checkout.
    for key in ("tension_dissolve","neck_light","eyebrows"):
        del lines[key]
    revisions = root / "notes/voice-0.13.0.json"
    changed = json.loads(revisions.read_text())
    lines.update(changed)
    sources.update(dict.fromkeys(changed,revisions.stem))
    lines["rub_short"] = short_rub
    sources["rub_short"] = "rub first sentence"
inventory = reference / "inventory.csv"
catalogue = reference / "voice-text.json"
with inventory.open(newline="") as stream:
    header, *rows = csv.reader(stream)
records = {row[0]:row for row in rows}
texts = json.loads(catalogue.read_text())

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def verify():
    if current:
        for key in ("tension_dissolve","neck_light","eyebrows"):
            if records[key][5]!="voice-0.11.0" or digest(assets/(key+".ogg"))!=records[key][4]:
                sys.exit("Start from a clean checkout to retain the short "+key+" master.")
    for key, line in lines.items():
        path = assets / (key+".ogg")
        if (key not in records or not path.exists() or texts.get(key)!=line
                or records[key][5:]!=[sources[key],line] or digest(path)!=records[key][4]):
            sys.exit(f"Missing or outdated {key}. Run the voice renderer for this version first.")

if "--check" in sys.argv:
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
    # Reuse verified takes when rebuilding in the same workspace.
    needed = {k:v for k,v in lines.items() if k!="rub_short" and not (
        k in records and records[k][5:]==[sources[k],v] and (assets/(k+".ogg")).exists()
        and digest(assets/(k+".ogg"))==records[k][4])}
    if needed:
        batch = tmp/"batch.json"
        batch.write_text(json.dumps(needed))
        subprocess.run([sys.executable,tmp/"generate.py",root/"tools/models",batch],check=True)
    if current:
        # Stream-copy at 5 s inside the measured pause from 3.515 to 6.795 s.
        subprocess.run(["ffmpeg","-v","error","-i",assets/"rub.ogg","-t","5",
                        "-c:a","copy","-map_metadata","-1",tmp/"rub_short.ogg"],check=True)
    for key, line in lines.items():
        target = tmp/(key+".ogg")
        if key=="rub_short":
            continue
        if key not in needed:
            shutil.copyfile(assets/(key+".ogg"),target)
            continue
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
        records[key]=[key,"speech",f"{seconds:.3f}",target.stat().st_size,digest(target),sources[key],line]
        texts[key]=line
    for key in lines:
        shutil.copyfile(tmp/(key+".ogg"),assets/(key+".ogg"))
with inventory.open("w",newline="") as stream:
    writer=csv.writer(stream,lineterminator="\n")
    writer.writerow(header)
    writer.writerows(records[key] for key in sorted(records))
catalogue.write_text(json.dumps(texts,ensure_ascii=False,indent=2,sort_keys=True)+"\n")
verify()
