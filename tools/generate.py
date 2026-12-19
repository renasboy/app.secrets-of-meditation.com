from models import *
import onnxruntime as rt
rt.disable_telemetry_events()
import sys
opt=rt.SessionOptions()
opt.intra_op_num_threads=3
folder=Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'models'
model,voices=assets(folder)
k=Kokoro.from_session(rt.InferenceSession(model,sess_options=opt,providers=['CPUExecutionProvider']),voices)
(ROOT/'clips').mkdir(exist_ok=True)
style=(.30*k.get_voice_style('af_bella')+.70*k.get_voice_style('af_nicole')).astype('float32')
for key,text in json.loads((ROOT/'catalogue.json').read_text()).items():
    target=ROOT/'clips'/(key+'.wav')
    if target.exists(): continue
    x,sr=k.create(text,voice=style,speed=.78,lang='en-us')
    x=np.array(x).flatten()
    assert sr==RATE and np.isfinite(x).all() and abs(x).max()>.001
    active=x[abs(x)>abs(x).max()*.01]
    x*=min(.85/abs(x).max(),10**(-22/20)/np.sqrt(np.mean(active**2)))
    ramp=np.sin(np.linspace(0,np.pi/2,360))**2
    x[:360]*=ramp
    x[-360:]*=ramp[::-1]
    with wave.open(str(target.with_suffix('.tmp')),'wb') as w:
        w.setparams((1,2,sr,0,'NONE','not compressed'))
        w.writeframes((x*32767).astype('<i2').tobytes())
    target.with_suffix('.tmp').replace(target)
    print(key,round(len(x)/sr,2),flush=True)
