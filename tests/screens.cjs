// Compare the original and recovered UI in the same Chromium process.
// The fake Native bridge supplies identical display data, including the version label.
const {chromium} = require('playwright')
const {pathToFileURL} = require('node:url')
const path = require('node:path')
const assert = require('node:assert/strict')
const roots = process.argv.slice(2)
assert.equal(roots.length, 2, 'Pass the two extracted assets/ui paths')

async function render(browser, root, dark) {
  const page = await browser.newPage({viewport:{width:360,height:780},deviceScaleFactor:1})
  const errors = []
  page.on('pageerror', err => errors.push(err.message))
  await page.addInitScript(dark => {
    const state = {dark,minutes:60,guidance:2,version:'0.10.2',recipe:'2345|125|0|',
      presets:[{id:'full',name:'Complete',duration:30,guided:true,recipe:'2345|125|0|'},
        {id:'custom.1',name:'Morning',duration:60,guided:true,recipe:'2345|125|0|'}],
      alarms:[{id:101,days:21,minute:570,lead:5,preset:'custom.1',enabled:true}]}
    window.Native = {
      read:()=>JSON.stringify(state),save:s=>Object.assign(state,JSON.parse(s)),
      allowed:()=>true,action:()=>{},parts:()=>JSON.stringify(
        [[0,240,240],[2,870,180],[3,465,120],[4,465,120],[5,1440,180],[6,120,120]])
    }
  },dark)
  await page.goto(pathToFileURL(path.resolve(root,'index.html')).href)
  const snapshots = {}
  async function check(name, step) {
    if(step) await page.evaluate(step)
    // Wait for font layout and the first paint after switching screens.
    await page.evaluate(async () => {
      await Promise.all(Array.from(document.images, image => image.decode()))
      await document.fonts.ready
      await new Promise(resolve => requestAnimationFrame(() => requestAnimationFrame(resolve)))
    })
    snapshots[name] = await page.screenshot({animations:'disabled'})
    assert.deepEqual(errors, [], name)
    assert.ok((await page.locator('main').innerText()).trim(), name)
  }
  await check('home')
  await check('exercises',()=>practice())
  await check('duration',()=>tab(1))
  await check('presets',()=>go('presets'))
  await check('guidance',()=>go('guidance'))
  await check('overrides',()=>go('overrides'))
  await check('settings',()=>go('settings'))
  await check('sound',()=>go('sound'))
  await check('reminders',()=>go('reminders'))
  await check('schedule',()=>schedule(0))
  await check('about',()=>go('about'))
  await check('timer',()=>tick({t:300000,total:3600000,practiceTitle:'Complete',
    guidanceLevels:[2,2,2,2,2,2,2],stages:[[0,'Preparation'],[240000,'Body scan']],
    paused:false,done:false,issue:''}))
  assert.equal(await page.locator('#clock').innerText(),'55:00')
  await page.close()
  return snapshots
}

;(async()=>{
  const browser = await chromium.launch({
    executablePath:process.env.CHROMIUM||undefined,
    // Rasterize complete frames on the CPU for repeatable rounded edges.
    args:['--disable-gpu-rasterization','--disable-partial-raster']
  })
  try {
    for(const dark of [true,false]){
      const a=await render(browser,roots[0],dark), b=await render(browser,roots[1],dark)
      for(const name of Object.keys(a))assert(a[name].equals(b[name]),'Screen changed: '+name)
      console.log(dark?'Dark':'Light',Object.keys(a).length,'matching screens')
    }
  } finally { await browser.close() }
})().catch(err=>{console.error(err);process.exitCode=1})
