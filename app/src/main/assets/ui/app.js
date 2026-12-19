Object.assign(icons,{
dimScreen:'M12 5a7 7 0 1 0 0 14 7 7 0 1 0 0-14M12 5v14M15 7v10M12 1v1M12 22v1M1 12h1M22 12h1M4 4l1 1M19 19l1 1M4 20l1-1M19 5l1-1',
moon:'M20 15A9 9 0 0 1 9 3a9 9 0 1 0 11 12Z',sun:'M17 12a5 5 0 1 1-10 0 5 5 0 1 1 10 0M12 1v3m0 16v3M1 12h3m16 0h3M4 4l2 2m12 12 2 2M4 20l2-2M18 6l2-2',
settings:'M15 12a3 3 0 1 1-6 0 3 3 0 1 1 6 0M10 2h4l.7 2.7 2 .8 2.4-1.3 2.6 3.2-1.8 2.2.4 2.1 2.4 1.4-1.4 4-2.7-.2-1.6 1.5.1 2.6-4 1.2-1.4-2.3-2.3-.3-2 1.6-3.1-2.8 1.2-2.3-.8-2L2 14v-4l2.7-.7.8-2-1.3-2.4L7.5 2.5 10 4Z',
sound:'M3 5h4m4 0h10M3 12h11m4 0h3M3 19h6m4 0h8M11 5a2 2 0 1 1-4 0 2 2 0 1 1 4 0M18 12a2 2 0 1 1-4 0 2 2 0 1 1 4 0M13 19a2 2 0 1 1-4 0 2 2 0 1 1 4 0',
play:'M6 3l14 9-14 9Z',pause:'M6 4h3v16H6zM15 4h3v16h-3Z',stop:'M5 5h14v14H5Z',
edit:'M4 16L17 3l4 4-13 13-5 1ZM14 6l4 4',left:'M15 5l-7 7 7 7',right:'M9 5l7 7-7 7',ok:'M4 12l5 5L20 6',
up:'M12 21V3m-7 7 7-7 7 7',down:'M12 3v18m-7-7 7 7 7-7',plus:'M4 12h16M12 4v16',minus:'M4 12h16',
Voice:'M9 5a3 3 0 1 1 6 0v7a3 3 0 1 1-6 0ZM5 11a7 7 0 0 0 14 0m-7 7v4m-4 0h8',
AUM:'M2 12h2m3-5v10m5-15v20m5-15v10m3-5h2',mute:'M3 3l18 18M9.6 6.1L13 3.5v6M13 14v6.5L6.8 16H3V8h3.8M16.6 8.4q2 1.8 1.2 5M19.5 5.5q4 4 1.7 10.4',
bell:'M4 17q2-3 2-8a6 6 0 1 1 12 0q0 5 2 8ZM10 20q2 3 4 0',
grip:'M9 5h.2M15 5h.2M9 12h.2M15 12h.2M9 19h.2M15 19h.2',clock:'M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0M12 5v7l5 3'
})
icons.Chime=icons[6];icons[7]=icons.mute
const $=s=>document.querySelector(s),main=$('main'),modal=$('aside')
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const I=(k,w=22,c='currentColor')=>
 k==='AUM'?'<span class="om" aria-hidden="true">ॐ</span>':`<svg aria-hidden="true" width="${w}" height="${w}" viewBox="0 0 24 24" fill="${['play','pause','stop','moon'].includes(k)?c:'none'}" stroke="${c}" stroke-width="${k=='grip'?3:1.6}" stroke-linecap="round" stroke-linejoin="round"><path d="${icons[k]}"/></svg>`
const color=i=>'var(--c'+i+')',ex=i=>I(i,26,color(i))
const B=(fn,text,cl='',label='',attrs='')=>`<button class="${cl}" onclick="${fn}" ${label?'aria-label="'+esc(label)+'"':''} ${attrs}>${text}</button>`
const left=t=>'<span class="left">'+t+'</span>',minor=t=>'<span class="minor">'+t+'</span>'
const row=(fn,title,v='',icon='')=>B(fn,icon+left(title)+minor(v)+I('right',16),'row')
const check=on=>`<span class="check ${on?'on':''}">${on?I('ok',17):''}</span>`
const toggle=on=>`<span class="switch ${on?'on':''}"><i></i></span>`
const dots=n=>'<span class="dots">'+[0,1,2].map(i=>'<i class="'+(i<=n?'full':'')+'"></i>').join('')+'</span>'
const footer=(t,f)=>'<footer>'+B(f,t,'cta')+'</footer>'
const names=['Preparation','','Body scan','Breathing','Visualization','Mind scan','Closing','Silence'],levels=['Minimal','Moderate','Detailed'],dirs=['Toes to head','Head to toes','Both directions','Alternate each session'],policies=['Manual','Ask first','Automatic'],days=['Mon','Tue','Wed','Thu','Fri','Sat','Sun']
const pad=n=>String(n).padStart(2,'0'),time=n=>pad(Math.floor(n/60))+':'+pad(n%60),len=n=>n%60?time(n):n/60+' min'
const act=(c,v='')=>Native.action(c,String(v))
let p,screenId='home',trail=[],d,parts,pair,session,drag,editId,alarm,preview='',focusBefore,returnSheet,starting=false
const initialVolumes={volVoice:85,volChime:50,volAUM:45,volBackground:35}
function read(){p=Object.assign({},initialVolumes,{minutes:30,guided:true,theme:0,opening:1,guidance:2,policy:1,interval:0,total:0,progress:0},JSON.parse(Native.read()));document.body.classList.toggle('light',!p.dark)}
function save(obj){Native.save(JSON.stringify(obj));read()}
function hide(){if(modal.hidden)return;if($('#natureRows'))act('sample');modal.hidden=true;modal.innerHTML='';main.inert=false;document.body.style.overflow='';if(focusBefore&&focusBefore.isConnected)focusBefore.focus({preventScroll:true});returnSheet=null;revealSession()}
function sheet(title,body,ret=null,action=''){
 let fresh=modal.hidden;if(fresh)focusBefore=document.activeElement
 modal.hidden=false;main.inert=true;document.body.style.overflow='hidden';returnSheet=ret
 modal.innerHTML=`<section role="dialog" aria-modal="true" aria-labelledby="title" tabindex="-1"><header><h2 class="flex" id="title">${title}</h2>${action}</header>${body}</section>`
 wireSwitches(modal);swipeSheet($('section'))
 $('section').focus({preventScroll:true})
 if(fresh&&!matchMedia('(prefers-reduced-motion: reduce)').matches)$('section').animate([{transform:'translateY(100%)'},{transform:'translateY(0)'}],{duration:225,easing:'ease-out'})
}
modal.onclick=e=>{if(e.target===modal)back()}
function confirmSheet(title,msg,yes,fn){sheet(title,'<p>'+msg+'</p><footer class="pair">'+B('hide()','Cancel','outline')+B(fn,yes,'cta')+'</footer>')}
function pick(title,items,sel,fn,ret=null){sheet(title,'<div class="choice">'+items.map((s,i)=>B(fn+'('+i+')',left(s)+(i===sel?check(true):''),'row')).join('')+'</div>',ret)}
function wireSwitches(root){
 root.querySelectorAll('.switch').forEach(track=>{
  const button=track.closest('button')
  if(!button)return
  let suppress=false
  button.classList.add('swipeSwitch')
  button.addEventListener('click',e=>{
   if(suppress&&e.detail){e.preventDefault();e.stopImmediatePropagation()}
  },true)
  button.onpointerdown=e=>{
   if(!e.isPrimary||e.button!==0)return
   suppress=false
   const on=track.classList.contains('on')
   button.setPointerCapture(e.pointerId)
   button.onpointermove=v=>{
    if(v.pointerId!==e.pointerId)return
    const dx=v.clientX-e.clientX
    if(Math.abs(dx)>6)suppress=true
    if(suppress)track.style.setProperty('--shift',Math.min(19,Math.max(0,(on?19:0)+dx))+'px')
   }
   button.onpointerup=button.onpointercancel=v=>{
    if(v.pointerId!==e.pointerId)return
    button.onpointermove=button.onpointerup=button.onpointercancel=null
    track.style.removeProperty('--shift')
    const dx=v.clientX-e.clientX
    if(v.type==='pointerup'&&Math.abs(dx)>=10){
     suppress=true
     if((dx>0)!==on)button.click()
    }
   }
  }
 })
}

function wireControls(){
 wireSwitches(main)
 const track=$('.themes')
 if(track){
  let x0=0,swiped=false
  track.onpointerdown=e=>{
   if(!e.isPrimary)return
   x0=e.clientX;swiped=false
   const target=e.target.closest('button')||track
   target.setPointerCapture(e.pointerId)
   track.onpointermove=v=>{
    if(v.pointerId!==e.pointerId)return
    let dx=v.clientX-x0
    if(Math.abs(dx)>10)swiped=true
    if(swiped)track.style.setProperty('--pos',Math.min(42,Math.max(0,(p.dark?0:42)+dx))+'px')
   }
   track.onpointerup=track.onpointercancel=v=>{
    if(v.pointerId!==e.pointerId)return
    track.onpointermove=track.onpointerup=track.onpointercancel=null
    track.style.removeProperty('--pos')
    if(swiped&&v.type==='pointerup'){
     const dx=v.clientX-x0
     if(Math.abs(dx)>12)theme(dx>0?2:1)
    }
   }
  }
  track.addEventListener('click',e=>{if(swiped&&e.detail){e.preventDefault();e.stopPropagation()}},true)
 }
 if(screenId==='sound')document.querySelectorAll('input[type=range]').forEach((el,i)=>{
  el.onpointerdown=e=>{
   if(!e.isPrimary||session&&!session.paused)return
   const key=keys[i]||selectedSounds(p.bg)[0]
   if(!key)return
   let active=false
   function motion(v){
    if(v.pointerId!==e.pointerId||active||Math.abs(v.clientX-e.clientX)<5)return
    active=true
    act('dragSample',key)
   }
   function release(v){
    if(v.pointerId!=null&&v.pointerId!==e.pointerId)return
    if(active)act('releaseSample')
    window.removeEventListener('pointermove',motion,true)
    for(const ev of ['pointerup','pointercancel','blur'])window.removeEventListener(ev,release,true)
   }
   window.addEventListener('pointermove',motion,true)
   for(const ev of ['pointerup','pointercancel','blur'])window.addEventListener(ev,release,true)
  }
 })
}
function silentRow(){
 const label='Silent timer'
 const detail=d.guided?'':d.interval===-1?' · No chime':d.interval===0?' + Closing chime':' + Chimes every '+d.interval+' min and at the end'
 return B('silent()','<span style="width:28px"></span>'+I('mute',26,'var(--m)')+left(label+'<small>'+d.minutes+' min'+detail+'</small>')+toggle(!d.guided),'row ex silentRow separated','','role="switch" aria-checked="'+!d.guided+'"')
}

function draw(){clearTimeout(idleTimer);hide();main.className=screenId;main.innerHTML=views[screenId]();wireControls();if(screenId==='timer')paint();if(screenId==='practice')wirePractice();if(screenId==='reminders')notice()}
function go(id){if(id!==screenId)trail.push(screenId);screenId=id;draw();scrollTo(0,0)}
function reloadHome(){read();trail=[];screenId='home';draw();scrollTo(0,0)
 if(p.ask&&p.guidance>0){save({ask:false});confirmSheet('Would you like more silence?','Change default guidance to '+levels[p.guidance-1]+'?','Change','less()')}}
function less(){save({guidance:p.guidance-1});reloadHome()}
function back(){
 if(!modal.hidden){if(returnSheet)return returnSheet();return hide()}
 if(screenId==='timer'&&main.classList.contains('quiet'))return revealSession()
 if(screenId==='timer')return endPrompt()
 if(screenId==='home')return act('exit')
 if(screenId==='practice'&&d.changed)return confirmSheet('Leave practice?','The changes to this practice have not been applied.','Discard','reloadHome()')
 if(screenId==='sound')act('sample')
 screenId=trail.pop()||'home';draw();scrollTo(0,0)
}
const crumbNames={home:'Home',settings:'Settings',practice:'Practice',reminders:'Reminders',guidance:'Guidance',timer:'Session'}
function ancestor(index){
 if(index===trail.length-1)return back()
 if(screenId==='sound')act('sample')
 if(trail[index]==='home'){
  if(trail.includes('practice')&&d?.changed)return confirmSheet('Leave practice?','The changes to this practice have not been applied.','Discard','reloadHome()')
  return reloadHome()
 }
 screenId=trail[index];trail=trail.slice(0,index);draw();scrollTo(0,0)
}
function nav(title,right='',label='Home'){
 const links=trail.map((id,i)=>B('ancestor('+i+')',(i===0?I('left',16):'')+(crumbNames[id]||label))).join('<span class="crumbSep" aria-hidden="true">/</span>')
 return '<nav><div class="crumbs">'+(links||B('back()',I('left',16)+label))+'</div>'+right+'</nav>'+(title?'<h1>'+title+'</h1>':'')
}
function themes(){return '<div class="themes" role="group" aria-label="Theme">'+['moon','sun'].map((k,i)=>B('theme('+(i+1)+')',I(k,20),p.dark==!i?'on':'',i?'Light theme':'Dark theme','aria-pressed="'+(p.dark==!i)+'"')).join('')+'</div>'}
function theme(theme){save({theme});draw()}
function pie(n){return `<svg width="26" height="26" viewBox="0 0 26 26"><circle cx="13" cy="13" r="11" fill="none" stroke="currentColor" stroke-width="1.6"/><circle cx="13" cy="13" r="4.3" transform="rotate(-90 13 13)" fill="none" stroke="currentColor" stroke-width="8.6" stroke-dasharray="${n*6.76} 30"/></svg>`}
function home(){
 let r=p.recipe.split('|'),a=p.presets.find(x=>x.id===p.selected),ids=Array.from(r[0],Number).filter(i=>r[1]&(1<<i))
 let desc=!p.guided?'Silent timer':a?esc(a.name):ids.length===4?'Complete':ids.length===1?names[ids[0]]:ids.length?ids.length+' exercises':'Silence'
 return `<nav>${themes()}${B("go('settings')",I('settings',26),'','Settings')}</nav>
 <div class="brand"><img src="${p.dark?'teal':'pearl'}.webp" alt="Secrets of Meditation"><p>This is your time.<br>Your moment to be with yourself.</p></div>
 <div class="times">${[15,30,45,60,p.other].map((n,i)=>B(i===4?'other()':'minutes('+n+')',(i===4?I('edit',24):pie(i+1))+(n?n+' min':'Other'),p.minutes===n&&(i<4||![15,30,45,60].includes(n))?'on':'',i===4?'Other duration'+(n?', '+n+' minutes':''):'')).join('')}</div>
 ${row('practice()', 'Practice',desc)}${row("go('guidance')",'Guidance',dots(p.guidance)+levels[p.guidance])}
 ${footer(I('play',18)+'Start session','start(this)')}`
}

function other(){minutePicker(false)}
function minutePicker(interval){
 const low=interval?5:15,high=interval?60:180,start=interval?(p.interval>0&&p.interval!==15?p.interval:p.lastInterval||10):(p.other||p.minutes)
 const id=interval?'every':'mins'
 sheet(interval?'Custom interval':'Other duration','<p class="center">'+(interval?'Every ':'')+low+' min to '+high+' min</p><div class="wheels single"><div id="'+id+'"></div></div><p id="err"></p>'+footer('Apply',interval?'applyInterval()':'applyMinutes()'),interval?intervals:null)
 const el=$('#'+id)
 el.className='wheel';el.role='spinbutton';el.tabIndex=0
 el.setAttribute('aria-label','Duration in minutes')
 el.setAttribute('aria-valuemin',low);el.setAttribute('aria-valuemax',high)
 el.innerHTML=Array.from({length:high-low+1},(_,i)=>'<div aria-hidden="true">'+(low+i)+' <span>min</span></div>').join('')
 const line=el.firstChild.offsetHeight,idx=()=>Math.min(high-low,Math.max(0,Math.round(el.scrollTop/line)))
 el.valueNow=()=>low+idx()
 el.onscroll=()=>{
  el.querySelector('.active')?.classList.remove('active')
  el.children[idx()].classList.add('active')
  el.setAttribute('aria-valuenow',el.valueNow())
 }
 el.scrollTop=(start-low)*line;el.onscroll()
 el.onclick=e=>{let item=e.target.closest('.wheel div');if(item)el.scrollTo({top:item.offsetTop-2*line,behavior:'smooth'})}
 el.onkeydown=e=>{
  let step={ArrowUp:-1,ArrowDown:1,PageUp:-10,PageDown:10,Home:-166,End:166}[e.key]
  if(step){e.preventDefault();el.scrollTop=(idx()+step)*line}
 }
}
function applyMinutes(){minutes($('#mins').valueNow(),true)}
function minutes(n,custom=false){if(!Number.isInteger(n)||n<15||n>180){$('#err').textContent='Enter 15 to 180 whole minutes.';return}
 let obj=custom?{other:n}:{}
 if(n!==p.minutes)Object.assign(obj,{minutes:n,selected:'',guided:p.selected?true:p.guided,recipe:p.selected?'2345|125|0|':p.recipe.split('|').slice(0,3).join('|')+'|',opening:p.selected&&p.selected!=='full'?1:p.opening})
 save(obj);draw()}
function start(b){if(starting)return;starting=true;b.disabled=true;act('start');setTimeout(()=>{if(starting){starting=false;b.disabled=false}},2400)}
const tau=2*Math.PI
function point(t,r=131){return [150+r*Math.sin(t*tau),150-r*Math.cos(t*tau)]}
function arc(start,end,col,width=11){return `<circle cx="150" cy="150" r="131" fill="none" stroke="${col}" stroke-width="${width}" stroke-dasharray="${(end-start)*131*tau} 830" transform="rotate(${start*360-90} 150 150)"/>`}
function dot(t,r,col,extra=''){let [x,y]=point(t);return `<circle cx="${x}" cy="${y}" r="${r}" fill="${col}" ${extra}/>`}
function pointer(el,begin,update,finish){
 el.onpointerdown=e=>{
 if(!e.isPrimary||e.target.closest('button:not(.grip)'))return
 let rect=el.getBoundingClientRect(),theta=e=>Math.atan2(e.clientX-rect.x-rect.width/2,rect.y+rect.height/2-e.clientY)/tau,prev=theta(e),total=0
 if(!begin(e,prev,rect))return
 el.setPointerCapture(e.pointerId);e.preventDefault()
 el.onpointermove=v=>{if(v.pointerId!==e.pointerId)return;let a=theta(v),delta=a-prev;prev=a;total+=delta-Math.round(delta);update(total,v)}
 el.onpointerup=el.onpointercancel=v=>{if(v.pointerId!==e.pointerId)return;el.onpointermove=el.onpointerup=el.onpointercancel=null;finish(v)}
 }}
let idleTimer, touching=false
function revealSession(){
 clearTimeout(idleTimer)
 if(screenId!=='timer')return
 main.classList.remove('quiet','dimmed')
 if(touching||drag!=null||session?.paused||session?.done||session?.issue||p.exploring||!modal.hidden)return
 idleTimer=setTimeout(()=>{
   if(screenId!=='timer'||!modal.hidden||touching||drag!=null||!session||session.paused||session.done||session.issue)return
   main.classList.add('quiet')
   main.classList.toggle('dimmed',!!p.dimTimer)
 },20000)
}
document.addEventListener('pointerdown',()=>{touching=true;clearTimeout(idleTimer)},true)
for(const name of ['pointerup','pointercancel'])document.addEventListener(name,()=>{
 touching=false
 if(!main.classList.contains('quiet'))revealSession()
})
document.addEventListener('keydown',revealSession,true)
document.addEventListener('visibilitychange',()=>{touching=false;if(!document.hidden)revealSession()})
function tick(s){
 if(drag!=null)return
 let first=!session;session=s;starting=false
 if(first){trail=[];screenId='timer';draw();scrollTo(0,0)}
 else if(screenId==='timer')paint()
}
function timer(){return `<nav>${themes()}${B("go('sound')",I('sound')+'Sound')}</nav><div class="space"></div><div class="ring" role="slider" tabindex="0" aria-label="Session position"><svg viewBox="0 0 300 300"></svg><div class="core"><span id="practiceTitle" dir="auto"></span><span id="clock"></span><span id="stage"></span><span id="sessionLevel"></span></div></div><p class="center" id="issue"></p><div class="space"></div><div id="actions"></div><button id="wake" aria-label="Show session controls" onclick="revealSession()"></button>`}
function paint(){
 let s=session,el=$('.ring'),t=drag==null?s.t:drag,frac=t/s.total
 let n=Math.ceil((s.total-t)/1000)
 $('#clock').textContent=time(n);$('#clock').style.fontSize=n>=6000?'min(17vw,80px)':''
 const incomingStage=s.stages.filter(a=>a[0]<=t).slice(-1)[0]?.[1]||'Meditation'
 const stage=incomingStage==='Focus Attention'?'Visualization':incomingStage
 const id=stage==='AUM'||stage==='Quiet rest'?5:names.indexOf(stage)
 const guidance=s.guidanceLevels?.[id]??p.guidance
 const label=stage==='Silence'?'No guidance':levels[guidance]+' guidance'
 const title=s.practiceTitle||'Meditation'
 $('#practiceTitle').textContent=title
 $('#stage').textContent=s.done?'Complete':stage
 const info=$('#sessionLevel')
 if(info.dataset.label!==label){
   info.dataset.label=label
   info.innerHTML=(stage==='Silence'?'':dots(guidance))+label
 }
 if($('#issue').textContent!==(s.issue||''))revealSession()
 $('#issue').textContent=s.issue||''
 el.setAttribute('aria-valuenow',Math.round(frac*100))
 el.setAttribute('aria-valuetext',[title,time(n)+' remaining',s.done?'Complete':stage,label].join(', '))
 $('.ring svg').innerHTML=arc(0,1,'var(--track)',5)+arc(0,frac,'var(--a)',5)+Array.from({length:12},(_,i)=>dot(i/12,2.4,'var(--ink)')).join('')+dot(frac,7,'var(--a)')
 let state=s.done?'done':s.paused?'resume':'pause'
 if($('#actions').dataset.state!==state){
 revealSession()
 $('#actions').dataset.state=state
 $('#actions').innerHTML=s.done?footer('Done','end()'):footer(I(s.paused?'play':'pause',18)+(s.paused?'Resume session':'Pause session'),"act('"+state+"')")+B('endPrompt()',I('stop',15)+'End session','a','', 'style="margin:12px auto"')}
 if(s.done){el.onpointerdown=null;el.onkeydown=null;return}if(drag!=null)return
 el.onkeydown=e=>{if(['ArrowLeft','ArrowRight'].includes(e.key))act('seek',s.t+(e.key==='ArrowRight'?15000:-15000))}
 // Starting on the handle wakes the display. Only a deliberate drag may interrupt audio.
 let origin,moved
 pointer(el,(e,angle,box)=>{
   revealSession()
   const [x,y]=point(frac)
   if(Math.hypot(e.clientX-box.x-x*box.width/300,e.clientY-box.y-y*box.width/300)>34)return false
   origin=e
   moved=false
   drag=s.t
   return true
 },(delta,e)=>{
   if(!moved&&Math.hypot(e.clientX-origin.clientX,e.clientY-origin.clientY)<5)return
   moved=true
   drag=Math.max(0,Math.min(s.total-1000,Math.round(s.t+delta*s.total)))
   for(let [at] of s.stages)if(Math.abs(at-drag)<Math.min(10000,s.total/150))drag=at
   paint()
 },e=>{
   if(e.type==='pointerup'&&moved&&drag!==s.t)act('seek',drag)
   drag=null
   paint()
 })
}
function endPrompt(){if(session.done)return end();confirmSheet('End session?','The timer and audio will stop.','End session','end()')}
function end(){session=null;act('end');reloadHome()}
function loadDraft(){
 let [order,mask,dir,manual]=p.recipe.split('|')
 let bg=(p.bgParts||'').split(',')
 d={bg:names.map((_,i)=>bg[i]?Number(bg[i]):-1),order,mask:+mask,dir:+dir,manual,minutes:p.minutes,opening:p.opening,guided:p.guided,interval:p.interval,tab:0}
 calc()
}
function practice(){loadDraft();go('practice')}
function settingsPresets(){loadDraft();go('presets')}
function recipe(){return [d.order,d.mask,d.dir,d.manual].join('|')}
function calc(){parts=JSON.parse(Native.parts(d.minutes,recipe()));pair=parts.findIndex((a,i)=>flex(a)&&flex(parts[i+1]))}
function flex(a){return a&&a[0]>=2&&a[0]<=5}
function data(){return {bgParts:d.bg.join(","),recipe:recipe(),minutes:d.minutes,guided:d.guided,opening:d.opening,interval:d.interval,mindAum:true,selected:''}}
function applyPractice(){if(d.changed)save(data());reloadHome()}
function tab(i){d.tab=i;draw()}
function practiceView(){
 let head=nav('',B("go('presets')",'Presets'+I('right',17)))+'<header><h1>Practice</h1>'+minor(d.minutes+' min total')+'</header>'
 let tabs='<div class="tabs">'+['Exercises','Duration'].map((t,i)=>B('tab('+i+')',t,i===d.tab?'on':'')).join('')+'</div>'
 let foot='<footer class="pair">'+B('namePreset()','Save as preset','outline')+B('applyPractice()','Apply','cta')+'</footer>'
 let body=d.tab?duration():[0,...Array.from(d.order,Number),6].map(i=>{
 let a=d.guided&&parts.find(a=>a[0]===i),mov=i>=2&&i<=5
 return `<div class="row ex" data-id="${i}">${mov?B('options('+i+')',I('grip'),'grip','Reorder '+names[i]):'<span style="width:28px"></span>'}
 ${ex(i)}${B('options('+i+')',esc(names[i])+'<small>'+(a?len(a[1])+(i===5&&d.opening?' · AUM':''):'Off')+'</small>','left'+(a?'':' off'))}
 ${B('options('+i+')',I('edit',18),'a','Edit '+names[i])}
 ${B('enable('+i+')',check(a),'','Include '+names[i],'aria-pressed="'+!!a+'"')}</div>`
 }).join('')+silentRow()

 return head+tabs+body+foot
}
function silent(){d.guided=!d.guided;d.changed=true;draw()}
function enable(i){d.mask^=1<<i;d.manual='';d.changed=true;calc();draw()}
function move(i,j){let a=d.order.split('');a.splice(j,0,...a.splice(i,1));d.order=a.join('');d.changed=true;calc();draw()}
function wirePractice(){
 if(!d.guided){
  main.querySelectorAll('.ex[data-id] button').forEach(b=>b.disabled=true)
  return
 }
 if(d.tab){
 let el=$('.edit');if(!el)return
 renderRing()
 if(atMinimum()||pair<0)return
 el.onkeydown=e=>{
  if(e.target.dataset.id && ['Enter',' '].includes(e.key)){
   e.preventDefault();selectBoundary(+e.target.dataset.id)
   el.querySelector('.core button:not(:disabled)')?.focus()
  }
  if(e.key==='Escape'){delete el.dataset.selected;renderRing()}
 }
 let start
 pointer(el,e=>{
   // Measure in screen pixels so the targets stay usable even on a small ring.
   // Where targets overlap, take the nearest boundary regardless of SVG paint order.
   let nearest=null,distance=28
   for(const handle of el.querySelectorAll('svg [data-id]')){
     const box=handle.getBoundingClientRect()
     const gap=Math.hypot(e.clientX-box.x-box.width/2,e.clientY-box.y-box.height/2)
     if(gap<=distance){nearest=handle;distance=gap}
   }
   if(!nearest){delete el.dataset.selected;renderRing();return false}
   selectBoundary(+nearest.dataset.id)
   start=parts[pair][1]
   main.classList.add("adjusting")
   return true
 },
 delta=>adjust(start+Math.round(delta*d.minutes*12)*5-parts[pair][1]),()=>main.classList.remove('adjusting'))
 }else document.querySelectorAll('.grip').forEach((el,i)=>{
 let parent=el.parentElement,y,j,rows,items
 pointer(el,e=>{y=e.clientY;j=i;items=Array.from(document.querySelectorAll('.grip'),g=>g.parentElement);rows=Array.from(document.querySelectorAll('.grip'),g=>g.getBoundingClientRect().y);return true},
 (_,e)=>{let offset=e.clientY-y;parent.classList.add('drag');parent.style.transform='translateY('+offset+'px)';j=rows.map((n,k)=>[Math.abs(n-rows[i]-offset),k]).sort((a,b)=>a[0]-b[0])[0][1]
 items.forEach((v,k)=>{if(v===parent)return
 const shift=k>i&&k<=j?-1:k<i&&k>=j?1:0
 v.style.transform='translateY('+(rows[k+shift]-rows[k])+'px)'})
 parent.dataset.position=(j+1)+' / 4'
 parent.parentNode.style.setProperty('--drop',parent.offsetTop+rows[j]-rows[i]+'px')
 parent.parentNode.style.setProperty('--dropH',parent.offsetHeight+'px')
 main.classList.add('sorting')},

 e=>{main.classList.remove('sorting');parent.classList.remove('drag');items.forEach(v=>v.style.transform='');if(e.type==='pointerup'&&i!==j)move(i,j)})
 })}
function atMinimum(){return pair>=0&&parts.every(a=>a[1]===a[2])}
function duration(){
 if(!d.guided)return '<p class="center">Silent timer</p><div class="ring edit"><svg viewBox="0 0 300 300">'+arc(0,1,color(7),14)+'</svg><div class="core"><strong>'+d.minutes+' min</strong></div></div><div class="legend">'+I('mute',22)+left('Silence')+time(d.minutes*60)+'</div>'

 const hint=pair<0?'Time follows the selected exercises.':atMinimum()?'To change duration select fewer exercises':'Drag a bullet to adjust time.'
 return '<p class="center">'+hint+'</p>'+'<div class="ring edit"><svg viewBox="0 0 300 300"></svg><div class="core"></div></div><div id="legend"></div>'}
function selectBoundary(i){
 pair=i
 $('.edit').dataset.selected=String(i)
 renderRing()
}
function renderRing(){
 const editing=$('.edit').dataset.selected!==undefined
 let a=0,arcs='',handles=''
 parts.forEach(([id,n],i)=>{let b=a+n/(d.minutes*60);arcs+=arc(a,b,color(id),14);a=b
 if(!atMinimum()&&flex(parts[i])&&flex(parts[i+1]))handles+=dot(a,12,editing&&i===pair?'var(--a)':'var(--bg)','stroke="var(--ink)" stroke-width="2"')+dot(a,24,'transparent','data-id="'+i+'" tabindex="0" role="button" aria-label="Adjust '+names[id]+' and '+names[parts[i+1][0]]+'"')})
 $('.edit svg').innerHTML=arcs+handles
 let h=$('.core')
 if(!editing){delete h.dataset.pair;h.innerHTML='<strong>'+d.minutes+' min</strong>'}
 else{
 let [i,n,min]=parts[pair],[j,m,low]=parts[pair+1]
 if(h.dataset.pair!==String(pair)){
 h.dataset.pair=pair
 h.innerHTML='<div class="allocation"><span>'+names[i]+'</span><strong style="color:'+color(i)+'"></strong></div>'+
 '<div class="allocation"><strong style="color:'+color(j)+'"></strong><span>'+names[j]+'</span></div>'+
 B('adjust(-15)',I('minus',19),'decrease','Shorten '+names[i])+
 B('adjust(15)',I('plus',19),'increase','Extend '+names[i])}
 let fields=h.querySelectorAll('strong'),bs=h.querySelectorAll('button')
 fields[0].textContent=time(n);fields[1].textContent=time(m);bs[0].disabled=n===min;bs[1].disabled=m===low}
 $('#legend').innerHTML=parts.map(([i,n],k)=>`<div class="legend ${k===pair||k===pair+1?'changing':''}"><i style="background:${color(i)}"></i>${left(names[i])}${time(n)}</div>`).join('')
}
function adjust(delta){
 let a=parts[pair],b=parts[pair+1],n=Math.max(a[2]-a[1],Math.min(delta,b[1]-b[2]))
 a[1]+=n;b[1]-=n;d.changed=true
 let arr=Array(7).fill(0);for(let [id,t] of parts)arr[id]=t
 d.manual=['v6',d.minutes,d.mask,...arr].join(',');renderRing()
}
function level(i){return p['level'+i]??-1}
function levelLabel(i){let n=level(i);return dots(n<0?p.guidance:n)+(n<0?'Default ('+levels[p.guidance]+')':levels[n])}
function options(i){
 editId=i;let j=d.order.indexOf(String(i)),mov=j>=0
 let body=row('chooseLevel()','Guidance',levelLabel(i))
 if(i===2)body+=row('direction()','Direction',dirs[d.dir],I(d.dir===1?'down':'up',18))
 if(i===5)body+=B('chant()',I('AUM')+left('AUM<small>Before the final silence</small>')+toggle(d.opening>0),'row','','aria-pressed="'+(d.opening>0)+'"')
 body+=soundRow(d.bg[i])
 if(mov)body+='<h3>Sequence</h3><div class="pair flex">'+B('move('+j+','+(j-1)+')',I('up',17)+'Move up','outline','',j===0?'disabled':'')+B('move('+j+','+(j+1)+')',I('down',17)+'Move down','outline','',j===3?'disabled':'')+'</div>'
 sheet(ex(i)+names[i],body+footer('Done','hide()'),null,minor(len(parts.find(a=>a[0]===i)?.[1]||0)))
}
function chant(){d.opening=d.opening?0:1;d.changed=true;options(5)}
function direction(){pick('Direction',dirs.map((s,i)=>'<span class="flex">'+I('up',18,i===1?'var(--track)':'currentColor')+I('down',18,i===0?'var(--track)':'currentColor')+s+'</span>'),d.dir,'setDir',()=>options(2))}
function setDir(i){d.dir=i;d.changed=true;options(2)}
function chooseLevel(i=editId){editId=i;pick('Guidance',[dots(p.guidance)+'Default ('+levels[p.guidance]+')',...levels.map((l,n)=>dots(n)+l)],level(i)+1,'setLevel',screenId==='practice'?()=>options(i):null)}
function setLevel(n){save({['level'+editId]:n-1});if(screenId==='practice')options(editId);else draw()}
function presetAction(action,obj){Native.preset(action,JSON.stringify(obj));read()}
function namePreset(i=-1){
 sheet(i<0?'Save as preset':'Rename preset','<input maxlength="48" id="presetName" placeholder="Preset name" aria-label="Preset name" value="'+(i<0?'':esc(p.presets[i].name))+'"><p id="err"></p>'+footer('Save','saveName('+i+')'))
}
function saveName(i){
 let name=$('#presetName').value.trim()
 if(!name||p.presets.some((x,j)=>i!==j&&x.name.toLowerCase()===name.toLowerCase())){$('#err').textContent='Enter a unique preset name.';return}
 if(i<0){presetAction('save',{...data(),name});reloadHome()}else{presetAction('rename',{id:p.presets[i].id,name});draw()}
}
function groupedPresets(picker=false){
 const selected=picker?alarm.preset:p.selected
 const list=p.presets.map((a,i)=>({...a,i,custom:a.id.startsWith('custom.')}))
 list.sort((a,b)=>a.duration-b.duration||a.name.localeCompare(b.name))
 let out=''
 for(const custom of [true,false]){
  const group=list.filter(a=>a.custom===custom)
  if(!group.length&&picker)continue
  out+='<h3>'+(custom?'Custom':'Suggested')+'</h3>'
  if(!group.length)out+='<p>Save a practice to see it here.</p>'
  for(const a of group){
   const edit=custom&&!picker
   const active=a.id===selected
   const title='<span class="presetDuration">'+a.duration+' min</span>'+left(esc(a.name))
   const marker='<span class="presetMark">'+(active?check(true):I('right',17))+'</span>'
   const choose=B((picker?'assignPreset':'use')+'('+a.i+')',title+marker,'presetSelect'+(edit?' editable':''),'','aria-pressed="'+active+'"')
   out+='<div class="presetRow">'+choose+(edit?B('manage('+a.i+')',I('edit',18),'editPreset','Edit '+a.name):'')+'</div>'
  }
 }
 return out
}
function presets(){
 return nav('Presets')+groupedPresets()+footer('Save current practice as preset','namePreset()')
}
function manage(i){let a=p.presets[i];sheet(esc(a.name),row('namePreset('+i+')','Rename')+row('replacePreset('+i+')','Replace with current practice')+row('removePreset('+i+')','Delete preset'))}
function replacePreset(i){confirmSheet('Replace preset?',esc(p.presets[i].name)+' will use the current practice and duration. Linked reminders will follow the change.','Replace','replaceNow('+i+')')}
function replaceNow(i){let a=p.presets[i];presetAction('save',{...data(),id:a.id,name:a.name});reloadHome()}
function removePreset(i){let a=p.presets[i],n=p.alarms.filter(r=>r.preset===a.id).length;confirmSheet('Delete preset?',esc(a.name)+(n?' and linked reminders ('+n+')':'')+' will be removed.','Delete','del('+i+')')}
function del(i){presetAction('delete',{id:p.presets[i].id});draw()}
function use(i){presetAction('use',{id:p.presets[i].id});reloadHome()}
let chosen
function guidance(){
 chosen=p.guidance
 return nav('Default guidance','',trail[trail.length-1]==='settings'?'Settings':'Home')+'<p>Applies to all practices unless an exercise has its own setting.</p>'+levels.map((l,i)=>B('selectLevel('+i+')',left(dots(i)+l+'<small>'+['A few short cues and long stretches of silence.','Gentle reminders with space to practise.','Step-by-step guidance and frequent reminders.'][i]+'</small>')+check(i===chosen),'card '+(i===chosen?'chosen':''))).join('')+
 row("editLevels()",'Guidance by exercise')+footer('Apply','applyLevel()')
}
function selectLevel(i){chosen=i;document.querySelectorAll('.card').forEach((el,j)=>{el.classList.toggle('chosen',i===j);el.lastElementChild.outerHTML=check(i===j);el.setAttribute('aria-pressed',j===i)})}
function editLevels(){save({guidance:chosen});go('overrides')}
function applyLevel(){save({guidance:chosen});back()}
function overrides(){return nav('Exercise guidance','','Guidance')+[0,2,3,4,5,6].map(i=>row('chooseLevel('+i+')',names[i],levelLabel(i),ex(i))).join('')+footer('Done','back()')}
function settings(){return nav('Settings')+'<h3>General</h3>'+row('appearance()','Theme',['System theme','Dark','Light'][p.theme],I(p.dark?'moon':'sun'))+B('toggleDim()',I('dimScreen')+left('Dim screen during session')+toggle(p.dimTimer),'row','','id="dimSetting" role="switch" aria-checked="'+!!p.dimTimer+'"')+row("go('sound')",'Sound','',I('sound'))+row("go('reminders')",'Reminders',p.alarms.filter(r=>r.enabled).length||'Off',I('bell'))+'<h3>Practice</h3>'+row("go('guidance')",'Default guidance',dots(p.guidance)+levels[p.guidance])+row('policy()','Guidance adaptation',policies[p.policy])+row('settingsPresets()','Presets')+'<div class="row">'+left('Total practice time')+minor(Math.floor(p.total/60000)+' min')+'</div><h3>Information</h3>'+row("go('about')",'About')}
function toggleDim(){save({dimTimer:!p.dimTimer});draw();$('#dimSetting').focus({preventScroll:true})}
function appearance(){pick('Theme',['System theme','Dark','Light'].map((l,i)=>'<span class="flex">'+I(['settings','moon','sun'][i])+l+'</span>'),p.theme,'theme')
}
function policy(){pick('Guidance adaptation',policies,p.policy,'setPolicy');$('section header').insertAdjacentHTML('afterend','<p>Reduce guidance after 300 minutes of Detailed or 1500 minutes of Moderate practice. Manual keeps the current level.</p><p>'+Math.floor(p.progress/60000)+' min at this level and '+Math.floor(p.total/60000)+' min in total</p>')}
function setPolicy(policy){save({policy});draw()}
function about(){
 return nav('About','','Settings')+`<div class="center story">
 <img src="${p.dark?'teal':'pearl'}.webp" alt="Secrets of Meditation">
 <p class="quote">A quiet space to be with yourself.</p>
 <p>Free. Offline. Open source.</p>
 <p>No ads, subscriptions or accounts.<br>No tracking. No hidden conditions.</p>
 <div class="thought">Silence is priceless.<br>It costs zero bytes.</div>
 <p>Created with love by<br><strong>Ego Programus and GPT-6.3 Astra</strong></p>
 </div>`+row('credits()','Sound credits','CarlosCarty')+
 '<p class="center imprint">GPLv3 · Version '+esc(p.version||'0.11.1')+'<br>Copyleft 🄯 '+new Date().getFullYear()+' · Ego Programus</p>'
}
function credits(){sheet('AUM · CarlosCarty','<p class="wrap">OM AUM MANTRA MALE CHANT Bb by CarlosCarty<br>https://freesound.org/people/CarlosCarty/sounds/522687/<br><br>Creative Commons Attribution 4.0<br>https://creativecommons.org/licenses/by/4.0/<br><br>Adapted for pitch, vowel tone, timing, stereo space, fades and Opus encoding.</p>'+footer('Done','hide()'))}
const keys=['Voice','Chime','AUM']
function sound(){
 preview=''
 return nav('Sound','',session?'Session':'Settings')+'<h3>Volume</h3>'+keys.map((k,i)=>`<div class="sound flex">${I(k,24,'var(--a)')}<div class="left"><div class="line">${k}<small id="v${i}">${p['vol'+k]??initialVolumes['vol'+k]}%</small></div><input type="range" min="0" max="100" aria-label="${k} volume" value="${p['vol'+k]??initialVolumes['vol'+k]}" oninput="volume(${i},+this.value)"></div>${B('listen('+i+')',I('play',15),'play','Preview '+k,'id="play'+i+'"')}</div>`).join('')+
 bgControl()+'<p class="minor">Drag a slider or tap play to preview.'+(session&&!session.paused?' Pause the session first.':'')+'</p><h3>Background</h3>'+soundRow(p.bg||0)+(session?'':row('intervals()','Interval chimes',bellName(p.interval),I('Chime')))+footer('Done','back()')
}
function volume(i,v){$('#v'+i).textContent=v+'%';let k='vol'+keys[i];p[k]=v;Native.save(JSON.stringify({[k]:v}))}
function listen(i){if(session&&!session.paused){sheet('Preview sound','<p>Pause the session to preview sounds.</p>'+footer('Done','hide()'));return}act('sample',preview===keys[i]?'':keys[i])}

function bellName(n){return n===-1?'Off':n===0?'Between exercises':'Every '+n+' min'}
function intervals(){
 let custom=p.interval>0&&p.interval!==15
 pick('Interval chimes',['Between exercises','Every 15 min',custom?'Custom · '+p.interval+' min':'Custom interval','Off'],custom?2:[0,15,null,-1].indexOf(p.interval),'setIntervalChoice')
}
function setIntervalChoice(i){
 if(i===2)return minutePicker(true)
 save({interval:[0,15,0,-1][i],selected:''});draw()
}
function applyInterval(){let n=$('#every').valueNow();save({interval:n,lastInterval:n,selected:''});draw()}
function presetLabel(id){if(id===null)return 'Choose a preset';let a=p.presets.find(x=>x.id===id);return (a?a.duration:p.minutes)+' min – '+(a?esc(a.name):'Current practice')}
function alarmRow(r,i){
 const item=p.presets.find(x=>x.id===r.preset)
 const title=esc(item?.name||'Current Practice'),duration=item?.duration||p.minutes
 const when=r.minute-r.lead,at=time((when+1440)%1440)+(when<0?' · previous day':'')
 const active=days.filter((_,k)=>r.days&(1<<k)).join(', ')
 const week=days.map((day,k)=>'<span class="'+(r.days&(1<<k)?'repeat':'')+'">'+day+'</span>').join('<span class="sep">•</span>')
 let head='<span class="alarmTime">'+time(r.minute)+'</span><span class="alarmTitle"><span class="durationText">'+duration+' min</span><span class="sep">•</span>'+title+'</span>'
 let body='<span class="week" aria-hidden="true">'+week+'</span>'
 let desc=time(r.minute)+', '+(item?.name||'Current practice')+', '+duration+' min, '+active+', reminder '+r.lead+' minutes before at '+at
 return '<div class="alarmItem '+(r.enabled?'':'inactive')+'">'+B('schedule('+i+')',head+body,'alarmEdit',desc)+B('switchAlarm('+i+')',toggle(r.enabled),'alarmSwitch','Reminder at '+time(r.minute),'role="switch" aria-checked="'+r.enabled+'"')+'</div>'
}
function reminders(){return nav('Reminders','','Settings')+'<div id="notice"></div>'+p.alarms.map(alarmRow).join('')+(!p.alarms.length?'<div class="brand">'+Icenter()+'<p>No reminders scheduled</p></div>':'')+footer(I('plus')+'Schedule a session','schedule()')}
function Icenter(){return '<div style="display:grid;place-items:center">'+I('bell',42,'var(--a)')+'</div>'}
function notice(){if($('#notice'))$('#notice').innerHTML=!Native.allowed()&&p.alarms.some(r=>r.enabled)?row("act('notifications')",'Enable notifications','Android settings'):''}
function schedule(i){alarm=Object.assign({},p.alarms[i]||{days:127,minute:420,lead:5,preset:p.presets.some(a=>a.id===p.selected)?p.selected:null,enabled:true});go('schedule')}
function switchAlarm(i){let r=p.alarms[i];r.enabled=!r.enabled;Native.alarm(JSON.stringify(r),false);read();draw()}
function reminderAt(){const m=alarm.minute-alarm.lead;return 'Reminder at '+time((m+1440)%1440)+(m<0?' · previous day':'')}
function editor(){
 return nav(alarm.id?'Edit reminder':'Schedule a session','','Reminders')+'<h3>Start time</h3>'+B('setTime()',time(alarm.minute)+I('edit',20),'time')+row('presetPick()','Preset',presetLabel(alarm.preset))+'<h3>Repeat</h3><div class="days">'+days.map((t,i)=>B('day('+i+')',t,alarm.days&(1<<i)?'on':'','','aria-pressed="'+!!(alarm.days&(1<<i))+'"')).join('')+'</div><h3>Remind me</h3><div class="tabs">'+[5,15].map(n=>B('lead('+n+')',n+' min before',n===alarm.lead?'on':'')).join('')+'</div><p class="center">'+reminderAt()+'</p><p id="err"></p>'+(alarm.id?B('deleteAlarm()','Delete reminder','a','','style="margin:0 auto"'):'')+footer('Save reminder','storeAlarm(false)')
}
function day(i){alarm.days^=1<<i;draw()}
function lead(n){alarm.lead=n;draw()}

function presetPick(){sheet('Preset',groupedPresets(true))}
function assignPreset(i){alarm.preset=p.presets[i].id;draw()}
function setTime(){
 sheet('Start time','<div class="wheels"><div id="hours"></div><b>:</b><div id="minutes"></div></div><p class="center">Swipe up or down · 24-hour time</p>'+footer('Apply','applyTime()'))
 wheel($('#hours'),24,Math.floor(alarm.minute/60),'Hour')
 wheel($('#minutes'),60,alarm.minute%60,'Minute')
}
function wheel(el,n,v,label){
 el.className='wheel';el.tabIndex=0;el.role='spinbutton';el.setAttribute('aria-label',label)
 el.setAttribute('aria-valuemin',0);el.setAttribute('aria-valuemax',n-1)
 el.innerHTML=Array.from({length:7*n},(_,i)=>'<div aria-hidden="true">'+pad(i%n)+'</div>').join('')
 const line=el.firstChild.offsetHeight,idx=()=>Math.round(el.scrollTop/line)+2
 let timer
 el.valueNow=()=>idx()%n
 function paintWheel(){el.querySelector('.active')?.classList.remove('active');el.children[idx()]?.classList.add('active');el.setAttribute('aria-valuenow',el.valueNow())}
 el.onscroll=()=>{paintWheel();clearTimeout(timer);timer=setTimeout(()=>{if(idx()<n||idx()>=6*n)el.scrollTop=(3*n+el.valueNow()-2)*line},220)}
 el.scrollTop=(3*n+v-2)*line;paintWheel()
 el.onclick=e=>{if(e.target!==el)el.scrollTo({top:e.target.offsetTop-2*line,behavior:'smooth'})}
 el.onkeydown=e=>{if(['ArrowUp','ArrowDown'].includes(e.key)){e.preventDefault();el.scrollTop+=(e.key==='ArrowDown'?1:-1)*line}}
}
function applyTime(){alarm.minute=$('#hours').valueNow()*60+$('#minutes').valueNow();draw()}
function swipeSheet(box){
 let y=0,dy=0,t=0,enabled=false
 box.addEventListener('touchstart',e=>{
 enabled=e.touches.length===1&&box.scrollTop<=0&&!e.target.closest('input,.wheel,.swipeSwitch')
 if(enabled){y=e.touches[0].clientY;t=performance.now();dy=0;box.style.transition='none'}
 },{passive:true})
 box.addEventListener('touchmove',e=>{
 if(!enabled)return
 let delta=e.touches[0].clientY-y
 if(delta<0&&!dy){enabled=false;return}
 if(!e.cancelable)return
 e.preventDefault();dy=Math.max(0,delta);box.style.transform='translateY('+dy+'px)'
 },{passive:false})
 const release=e=>{
 if(!enabled)return
 enabled=false
 const close=e.type==='touchend'&&(dy>Math.min(90,box.offsetHeight*.24)||dy>32&&dy/(performance.now()-t)>.55)
 box.style.transition='transform .16s ease-out';box.style.transform=close?'translateY(105%)':''
 if(close)setTimeout(()=>{if(box.isConnected)hide()},165)
 }
 box.ontouchend=box.ontouchcancel=release
}
function deleteAlarm(){confirmSheet('Delete reminder?',time(alarm.minute)+' · '+presetLabel(alarm.preset),'Delete','storeAlarm(true)')}
function storeAlarm(remove){if(!remove&&!alarm.id&&!p.presets.some(a=>a.id===alarm.preset)){presetPick();return}if(!alarm.days&&!remove){$('#err').textContent='Select at least one day.';return}Native.alarm(JSON.stringify(alarm),remove);hide();read();back()}
const nature=['Rain','Ocean','Birds','Wind']
Object.assign(icons,{
 ambient:'M3 7q4-4 9 0t9 0M3 12q4-4 9 0t9 0M3 17q4-4 9 0t9 0',
 Rain:'M6 14a4 4 0 0 1-1-8 6 6 0 0 1 11.6 1A3.5 3.5 0 1 1 18 14ZM8 17l-2 4m7-4-2 4m7-4-2 4',
 Ocean:'M2 14q3 3 6 0t6 0 7 0M2 19q3 3 6 0t6 0 7 0M2 10c6 0 7-9 14-7q4 1 5 5-6-4-7 2',
 Birds:'M2 18l6-6 4-6a4.6 4.6 0 0 1 8 1l2.5 1.4-3 1Q19 19 9 18H2ZM6 15q6 1 8-5M9 18l-1 3m5-3v3M16.8 6.8h.1',
 Wind:'M3 8h9a3 3 0 1 0-3-3M2 12h17a3 3 0 1 0-3-3M5 16h9a3 3 0 1 1-3 3',
 Background:'M2 7h3m4 0h13M2 17h12m4 0h4M9 7a2 2 0 1 1-4 0 2 2 0 1 1 4 0M18 17a2 2 0 1 1-4 0 2 2 0 1 1 4 0'
})
function selectedSounds(mask){return nature.filter((_,k)=>mask&(1<<k))}
function bgName(mask){let a=selectedSounds(mask);return !mask?'Silence':a.length===1?a[0]:a.length+' sounds'}
function soundRow(mask){
 let auto=mask<0;if(auto)mask=p.bg||0
 return row('background()','Nature sounds',(auto?'Default · ':'')+bgName(mask),I('ambient',26))
}
let draftSound=0
function background(){
 const local=screenId==='practice'
 draftSound=local?d.bg[editId]:p.bg||0
 let body='<p>Choose one or more. Sounds fade in one at a time, with silence in between.</p><div id="natureRows"></div>'
 if(!session||session.paused)body+='<p class="center">Tap play to preview.</p>'
 else body+='<p class="center">Pause the session to preview.</p>'
 sheet('Nature sounds',body+footer('Done','acceptSounds()'),local?()=>{act('sample');options(editId)}:null)
 soundChoices()
}
function soundChoices(){
 const option=(id,icon,label,selected)=>B('chooseSound('+id+')',I(icon,31,'var(--a)')+left(label)+check(selected),'left flex','','aria-pressed="'+selected+'"')
 $('#natureRows').innerHTML=(screenId==='practice'?'<div class="row">'+option(-1,'ambient','Default · '+bgName(p.bg||0),draftSound===-1)+'</div>':'')+
 '<div class="row">'+option(0,'mute','Silence',draftSound===0)+'</div>'+
 nature.map((k,i)=>'<div class="row">'+option(1<<i,k,k,draftSound>0&&!!(draftSound&(1<<i)))+B('previewNature('+i+')',I(preview===k?'stop':'play',16),'play','Preview '+k,'id="nature'+i+'" '+(session&&!session.paused?'disabled':''))+'</div>').join('')
}
function chooseSound(id){draftSound=id<=0?id:(Math.max(0,draftSound)^id);soundChoices()}
function acceptSounds(){
 if(screenId==='practice'){act('sample');d.bg[editId]=draftSound;d.changed=true;options(editId)}
 else {save({bg:draftSound,selected:''});draw()}
}
function previewNature(i){act('sample',preview===nature[i]?'':nature[i])}
function bgControl(){
 const v=p.volBackground??initialVolumes.volBackground
 return '<div class="sound flex">'+I('Background',24,'var(--a)')+'<div class="left"><div class="line">Background<small id="bgValue">'+v+'%</small></div><input type="range" min="0" max="100" aria-label="Background volume" value="'+v+'" oninput="bgVolume(+this.value)"></div>'+B('previewNature('+nature.indexOf(selectedSounds(p.bg)[0])+')',I('play',16),'play','Preview background','id="bgPlay" '+(!p.bg||session&&!session.paused?'disabled':''))+'</div>'
}
function bgVolume(v){$('#bgValue').textContent=v+'%';p.volBackground=v;Native.save(JSON.stringify({volBackground:v}))}
function sampleDone(k=''){
 preview=k
 if(screenId==='sound'){
 keys.forEach((v,i)=>$('#play'+i).innerHTML=I(v===k?'stop':'play',16))
 $('#bgPlay').innerHTML=I(nature.includes(k)?'stop':'play',16)
 }
 if($('#natureRows'))nature.forEach((v,i)=>$('#nature'+i).innerHTML=I(v===k?'stop':'play',16))
}

const views={home,practice:practiceView,timer,presets,guidance,overrides,settings,about,sound,reminders,schedule:editor}
document.addEventListener('keydown',e=>{if(e.key==='Escape')back()})
reloadHome()