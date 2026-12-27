package com.secrets_of_meditation.app

import java.time.*

val levels=listOf("●○○  Minimal","●●○  Moderate","●●●  Detailed")
data class Reminder(val id:Int,val days:Int,val minute:Int,val lead:Int,val preset:String,val enabled:Boolean=true){
    fun next(now:ZonedDateTime):ZonedDateTime{
        for(n in 0L..8L){
            val date=now.toLocalDate().plusDays(n)
            if(days and (1 shl (date.dayOfWeek.value-1))==0)continue
            val alarm=date.atTime(minute/60,minute%60).atZone(now.zone).minusMinutes(lead.toLong())
            if(alarm>now)return alarm
        }
        error("Select a day")
    }
}
fun threshold(level:Int)=when(level){2->300*60000L;1->1500*60000L;else->Long.MAX_VALUE}

val intervals=1..180

// The longest clip is the 20 s chant. Reserve 5 s after it and 6 s after
// the 12 s bell. Boundaries get extra space to prevent double bells.
fun Plan.withIntervals(total:Long,minutes:Int):Plan{
    if(minutes == -1) return copy(events=events.filterNot { it.clip == "rin" })
    if(minutes !in intervals) return this
    val period=minutes*60000L
    val combined=events.filterNot { it.clip=="rin" && it.at<total }.toMutableList()
    val boundaries=stages.keys+total
    val closing=stages.entries.find{it.value=="Closing"}?.key?:total
    for(at in period until closing step period){
        if(boundaries.any{kotlin.math.abs(it-at)<30000L})continue
        if(combined.any{it.at in (at-25000L)..(at+18000L)})continue
        if(stages.filterKeys{it<=at}.values.lastOrNull() in listOf("AUM","Quiet rest","Preparation","Closing"))continue
        combined+=Cue(at,"rin",.27f)
    }
    return copy(events=combined.sortedBy{it.at})
}
