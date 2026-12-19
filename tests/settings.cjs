const vm=require('node:vm'),fs=require('node:fs'),assert=require('node:assert/strict')
const nodes={},el=s=>nodes[s]??={classList:{toggle(){},remove(){}},style:{},hidden:true,dataset:{},setAttribute(){},querySelectorAll:()=>[]}
const data={}
const c=vm.createContext({document:{querySelector:el,body:el('body'),addEventListener(){}},window:{addEventListener(){}},clearTimeout(){},setTimeout(){},Native:{read:()=>JSON.stringify(data),save:s=>Object.assign(data,JSON.parse(s))}})
const run=s=>vm.runInContext(s,c)
for(const f of ['icons','app'])run(fs.readFileSync(__dirname+'/../app/src/main/assets/ui/'+f+'.js','utf8').replace(/reloadHome\(\)\s*$/,''))
function check(expected){
  run('read()')
  assert.deepEqual([...run('sound()').matchAll(/type="range"[^>]*?value="(\d+)"/g)].map(m=>Number(m[1])),expected)
}
for(const dark of [true,false]){
 for(const k of Object.keys(data))delete data[k]
 data.dark=dark
 check([85,50,45,35])
 Object.assign(data,{volVoice:83,volChime:51,volAUM:45,volBackground:38})
 check([83,51,45,38])
 run('bgVolume(0)')
 check([83,51,45,0])
 for(const n of ['Focus Attention','Visualization']){
 run('session={stages:[[0,"'+n+'"]],guidanceLevels:[2,2,2,2,0,2,2],t:100,total:3600000};paint()')
 assert.equal(el('#stage').textContent,'Visualization')
 assert.ok(el('#sessionLevel').innerHTML.endsWith('Minimal guidance'))
 }
}
console.log("Passed defaults, existing settings, mute, visualization, overrides")
