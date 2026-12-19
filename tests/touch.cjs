// Exercise actual Chromium touch dispatch, including CSS hit testing and pointer capture.
const {chromium}=require('playwright')
const assert=require('node:assert/strict')
const {pathToFileURL}=require('node:url')
const path=require('node:path')
const source=process.argv[2]||'app/src/main/assets/ui'
const url=pathToFileURL(path.resolve(source,'index.html')).href

async function test(browser,width,height,dark){
 const page=await browser.newPage({viewport:{width,height},isMobile:true,hasTouch:true})
 const errors=[]
 page.on('pageerror',err=>errors.push(err.message))
 await page.addInitScript(dark=>{
  const data={dark,dimTimer:true,minutes:60,guidance:2,recipe:'2345|125|0|',presets:[],alarms:[]}
  window.actions=[]
  window.Native={
   read:()=>JSON.stringify(data),save:s=>Object.assign(data,JSON.parse(s)),
   allowed:()=>true,action:(k,v)=>actions.push([k,v]),
   parts:()=>JSON.stringify([[0,240,240],[2,870,180],[3,465,120],[4,465,120],[5,1440,180],[6,120,120]])
  }
  // Fire the real inactivity callback on demand, without waiting twenty seconds per case.
  const timeout=window.setTimeout.bind(window)
  window.setTimeout=(fn,ms,...a)=>{
   if(ms===20000)window.idle=fn
   return timeout(fn,ms,...a)
  }
 },dark)
 const client=await page.context().newCDPSession(page)
 const send=(type,pt)=>client.send('Input.dispatchTouchEvent',{type,touchPoints:pt?[pt]:[]})
 const down=pt=>send('touchStart',pt), move=pt=>send('touchMove',pt), up=()=>send('touchEnd')
 const tap=async pt=>{await down(pt);await up()}
 const mark=async(sel,f,offset=0)=>{
  const b=await page.locator(sel).boundingBox()
  const r=b.width*131/300+offset
  return {x:b.x+b.width/2+r*Math.sin(2*Math.PI*f),y:b.y+b.height/2-r*Math.cos(2*Math.PI*f)}
 }
 const dragTo=async(sel,from,to,offset=0)=>{
  await down(await mark(sel,from,offset))
  for(let i=1;i<=5;i++)await move(await mark(sel,from+(to-from)*i/5,offset))
  await up()
 }
 const seeks=()=>page.evaluate(()=>actions.filter(x=>x[0]==='seek').map(x=>Number(x[1])))
 const dim=async()=>{
  await page.evaluate(()=>idle())
  assert(await page.locator('main.quiet.dimmed').count())
 }
 await page.goto(url)
 await page.evaluate(()=>{
  window.state={t:900000,total:3600000,practiceTitle:'Complete',guidanceLevels:[2,2,2,2,2,2,2],
   stages:[[0,'Visualization']],paused:false,done:false,issue:''}
  tick(state)
 })
 await dim()
 await down(await mark('.ring',.25))
 assert.equal(await page.locator('main.quiet').count(),0)
 await move(await mark('.ring',.33))
 await move(await mark('.ring',.41))
 await move(await mark('.ring',.5))
 await up()
 const first=await seeks()
 assert.equal(first.length,1)
 assert(Math.abs(first[0]-1800000)<2500,String(first))
 await page.evaluate(()=>tick(state))
 await dim()
 await tap(await mark('.ring',.25))
 assert.equal((await seeks()).length,1)
 await dim()
 await tap(await mark('.ring',.65))
 assert.equal((await seeks()).length,1)
 await dim()
 const button=await page.locator('#actions button').first().boundingBox()
 await tap({x:button.x+button.width/2,y:button.y+button.height/2})
 await page.waitForSelector('main:not(.quiet)')
 assert(!await page.evaluate(()=>actions.some(x=>x[0]==='pause'||x[0]==='end')))
 await dim()
 await down(await mark('.ring',.25))
 await move(await mark('.ring',.35))
 await send('touchCancel')
 assert.equal((await seeks()).length,1)
 await page.evaluate(()=>tick({...state,t:0}))
 await dim()
 await down(await mark('.ring',0))
 await page.evaluate(()=>tick({...state,t:500}))
 await move(await mark('.ring',.1))
 await up()
 assert.equal((await seeks()).length,2)
 await page.evaluate(()=>tick({...state,t:1800000}))
 await dragTo('.ring',.5,.4)
 const all=await seeks()
 assert.equal(all.length,3)
 assert(Math.abs(all[2]-1440000)<2500,String(all))
 await page.reload()
 await page.evaluate(()=>{practice();tab(1)})
 const sizes=()=>page.evaluate(()=>parts.map(p=>p[1]))
 const before=await sizes()
 // A press 25 CSS pixels inside the marker misses the old scaled SVG target.
 await dragTo('.edit',1110/3600,1110/3600+.04,-25)
 const after=await sizes()
 assert(after[1]>before[1] && after[2]<before[2],String(after))
 assert.equal(after.reduce((sum,n)=>sum+n),3600)
 assert.deepEqual(after.slice(3),before.slice(3))
 await page.locator('.decrease').tap()
 assert.equal((await sizes())[1],after[1]-15)
 await page.locator('.increase').tap()
 assert.deepEqual(await sizes(),after)
 assert.deepEqual(errors,[])
 await page.close()
 console.log(width,height,dark?'dark':'light','wake, seek, cancel, tap safety and duration adjustments passed')
}
;(async()=>{
 const b=await chromium.launch({executablePath:process.env.CHROMIUM||undefined})
 try{
  for(const dark of [true,false]){
   await test(b,360,740,dark)
   await test(b,412,892,dark)
  }
 }finally{await b.close()}
})().catch(err=>{console.error(err);process.exitCode=1})
