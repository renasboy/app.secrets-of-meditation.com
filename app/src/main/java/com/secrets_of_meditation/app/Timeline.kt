package com.secrets_of_meditation.app

data class Cue(val at:Long,val clip:String,val volume:Float)
data class Plan(val stages:Map<Long,String>,val events:List<Cue>)
fun dragDelta(from:Double,to:Double):Double{
    val d=to-from
    return when{ d>Math.PI->d-2*Math.PI; d< -Math.PI->d+2*Math.PI;else->d}
}
fun chantCount(m:Int,len:Int)=minOf(when{m<30->3;m<45->5;else->7},when{len<228->3;len<300->5;else->7})

// Use seconds within a section. Stage transitions and Cue timestamps are in milliseconds.
fun program(m:Int,chant:Boolean,guided:Boolean,r:Recipe,reverse:Boolean,rule:IntArray):Plan{
    if(!guided)return Plan(mapOf(0L to "Silence"),listOf(Cue(m*60000L,"rin",.48f)))
    val stages=sortedMapOf<Long,String>()
    val events=mutableListOf<Cue>()
    var start=0
    fun say(at:Int,name:String,gain:Float=.78f){events+=Cue((start+at)*1000L,name,gain)}
    fun script(s:String,gain:Float=.78f){
        for(pair in s.split(' ').chunked(2))say(pair[0].toInt(),pair[1],gain)
    }
    for(part in divide(m,r)){
        val id=part.id
        val len=part.seconds
        val level=rule.getOrElse(id){0}
        stages[start*1000L]=titles[id]
        if(start>0)say(0,"rin",if(id==6).45f else .50f)
        when(id){
            0->{
                val warm=len-111
                if(len>=225 && level==2)script("2 quiet 16 pen 30 seat 45 posture 57 relax 68 adjust 79 eyes 87 leave 99 hurry 111 time")
                else{
                    if(level>0)say(2,"quiet")
                    say(16,"seat")
                    if(level>0)say(32,"relax")
                    if(level>0)say(43,"adjust")
                    if(level>0)say(53,"eyes")
                    say(maxOf(59,warm-14),"time")
                }
                say(warm,"palms")
                say(warm+7,if(level==0)"rub_short" else "rub")
                say(warm+20,"rub_face")
                if(level==2)say(warm+27,"head")
                say(warm+36,"rub_arms")
                say(warm+44,"rub_body")
                say(warm+56,"prepare_hands")
                say(warm+64,"lift_heart")
                say(warm+75,"throat_lift")
                say(warm+83,"eye_lift")
                say(warm+91,"crown_lift")
                say(warm+101,"lower")
            }
            2->{
                say(14,"first_scan")
                if(level>0)say(24,"one_by_one")
                val both=r.direction==2
                val budget=(len-56)/(if(both)2 else 1)
                val route=when{
                    level==2 && budget>=270->"toes soles heels ankles calves knees thighs hips abdomen navel back blades chest shoulders upper elbows forearms wrists palms fingers fingertips neck jaw cheeks brow forehead crown"
                    level>0 && budget>=117->"feet lower thighs hips abdomen back chest shoulders arms hands neck face crown"
                    else->"feet legs abdomen chest arms hands head crown"
                }.split(" ")
                val path=when{
                    both->route+route.reversed().drop(1)
                    r.direction==1 || r.direction==3 && reverse->route.reversed()
                    else->route
                }
                // Reserve time for each spoken reminder before sharing the remaining silence.
                val span=len-28-36
                val reminders=path.mapIndexed { i,name ->
                    val next=path.getOrNull(i+1)
                    when {
                        name in listOf("hands","fingertips") && next in listOf("neck","head") -> "up_arms"
                        name in listOf("neck","head") && next in listOf("hands","fingertips") -> "down_arms"
                        level==2 && name in listOf("hips","back","shoulders","jaw","brow","face") -> "tension_dissolve"
                        level==1 && name in listOf("hips","shoulders","face") -> "tension_dissolve"
                        else -> null
                    }
                }
                val extra=reminders.count{it!=null}*12
                val include=span-extra>=path.size*6
                val shared=if(include)span-extra else span
                var reserved=0
                var releases=0
                path.forEachIndexed{i,name->
                    val at=36+shared*i/path.size+reserved
                    say(at,"part_$name",.70f)
                    val cue=reminders[i]
                    if(include && cue!=null){
                        val delay=if(cue!="tension_dissolve") shared/path.size else 8
                        // Keep the original time slot even when Minimal leaves it silent.
                        if(cue=="tension_dissolve"){
                            val line=if(releases++<3)"tension_area" else "tension_dissolve"
                            say(at+delay,line,.64f)
                        }else if(level>0 || cue!="up_arms")say(at+delay,cue,.64f)
                        reserved+=12
                    }
                }
                if(level>0)say(len-26,"whole_body")
                if(level>0)say(len-18,"rest")
                if(level==2)say(len-12,"warmth",.66f)
            }
            3->{
                if(level==2 && len>=210)script("16 breathe 29 gentle_control 43 pace 65 invitation 75 and_out 106 longer 140 next 150 release 168 exhale_release 186 steady",.70f)
                else{
                    say(15,"gentle_control",.68f)
                    if(level>0)say(29,"pace",.68f)
                    script("48 invitation 58 and_out",.68f)
                    say(73,"exhale_release",.65f)
                    if(level>0)say(89,"longer",.68f)
                    if(level>0 && len>=160)say(133,"steady",.65f)
                }
            }
            4->{
                val path=when{
                    level==2 && len>=225->"glow rise clear below solar chest_light neck_light eyebrows top column"
                    level>=1->"glow solar chest_light eyebrows top column"
                    else->"glow chest_light top column"
                }.split(" ")
                fun lightAt(i:Int)=15+(len-15)*i/path.size
                path.forEachIndexed{i,name->
                    val at=lightAt(i)
                    if(name=="column" && (level==0 || (m==15 && level==1)))return@forEachIndexed
                    say(at,name,.67f)
                    if(name=="top" && level>0 && lightAt(i+1)-at>=17){
                        // "top" lasts 4.8 s, "filled_light" lasts 3.0 s.
                        say(at+7,"filled_light",.62f)
                        say(at+13,"glowing",.59f)
                    }
                }
            }
            5->{
                val n=if(chant)chantCount(m,len)else 0
                // Keep the original guidance budget. Widen only the final two gaps.
                val span=if(n==0)0 else n*24-4
                val free=len-span
                script("15 natural_flow 29 locate",.65f)
                val offset=when{
                    level==2 && free>=370->{
                        script("47 belly_chest 60 nose_tip 78 choose 100 appear 111 past 124 future 145 wandering 182 acknowledge 204 allow 224 present 256 noticed 287 paper 339 quietly",.62f)
                        358
                    }
                    level>0 && free>=175->{
                        script("52 wandering 76 acknowledge 94 allow 115 present 138 quietly",.62f)
                        155
                    }
                    else->{
                        say(47,"wandering",.62f)
                        say(65,"present",.62f)
                        85
                    }
                }
                if(n>0){
                    val at=minOf(free-20,offset+maxOf(0,free-offset-35)/3)
                    val stretch=minOf(6, maxOf(0,free-at-14))
                    stages[(start+at)*1000L]="AUM"
                    for(i in 0 until n){
                        val gain=when(minOf(i,n-1-i)){0->.25f;1->if(n==3)1f else .5f;else->1f}
                        val later=when(i){n-1->stretch;n-2->stretch/3;else->0}
                        say(at+i*24+later,"aum",gain)
                    }
                    val rest=at+span+stretch
                    stages[(start+rest)*1000L]="Quiet rest"
                    // Protect a stretch of quiet before a soft reprise and the final 10 s.
                    val reprise=when{
                        m>=45 && len-rest>=115->3
                        m>=30 && len-rest>=70->1
                        else->0
                    }
                    if(reprise>0){
                        val first=len-30*reprise
                        stages[(start+first)*1000L]="AUM"
                        if(reprise==3)say(first,"aum",.35f)
                        if(reprise==3)say(first+30,"aum",.26f)
                        say(len-30,"aum",if(reprise==3).18f else .22f)
                        stages[(start+len-10)*1000L]="Quiet rest"
                    }
                }
            }
            6->{
                say(14,"body",.63f)
                if(level>0)say(23,"support",.65f)
                say(36,"prepare_hands",.68f)
                say(45,"closing_raise",.68f)
                say(63,"closing_bows",.66f)
                say(108,"open",.70f)
                say(117,"thanks",.68f)
            }
        }
        start+=len
    }
    if(!r.enabled(6))say(0,"rin",.48f)
    return Plan(stages,events)
}

fun Plan.softened(total:Long):Plan{
    if(stages.size==1 && stages.values.firstOrNull()=="Silence")return this
    var prev:Long?=null
    val closing=stages.entries.find{it.value=="Closing"}?.key?:total
    return copy(events=events.map{cue->
        val gap=prev?.let{cue.at-it}?:0L
        prev=cue.at
        val quiet=((gap-30000)/90000f).coerceIn(0f,1f)
        val f=(cue.at.toFloat()/total).coerceIn(0f,1f)
        val progress=f*f*(3-2*f)
        val factor=when(cue.clip){
            "aum"->1f
            "rin"->1f-.08f*progress-.2f*quiet
            else->{
                val recovery=if(closing<total)((cue.at-closing).toFloat()/(total-closing)).coerceIn(0f,1f)else 0f
                (1f-.18f*quiet)*(1f-.16f*progress+.1f*recovery)
            }
        }
        cue.copy(volume=cue.volume*factor)
    })
}

// Eligibility is based on completed practice time at session start.
fun Plan.withInvitation(totalMs:Long,heard:Int):Plan{
    if(totalMs<3000L*60000 || heard>=3)return this
    val closing=stages.entries.find{it.value=="Closing"}?.key ?: return this
    return copy(events=events.flatMap { cue ->
        if(cue.clip=="open")listOf(cue.copy(at=closing+94000),Cue(closing+104000,"independent",.66f))
        else listOf(cue)
    })
}
