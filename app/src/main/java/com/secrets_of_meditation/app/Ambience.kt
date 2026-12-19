package com.secrets_of_meditation.app

val nature=listOf("Rain","Ocean","Birds","Wind")
data class WindowSound(val start:Long,val end:Long,val sound:String)

fun soundWindows(stages:Map<Long,String>,total:Long,defaultMask:Int,overrides:String):List<WindowSound>{
    val windows=mutableListOf<WindowSound>()
    val changes=stages.toSortedMap().entries.toList()
    val masks=overrides.split(",")
    for((i,stage) in changes.withIndex()){
        val id=titles.indexOf(stage.value)
        if(id !in 0..7) continue
        val mask=masks.getOrNull(id)?.toIntOrNull()?.takeIf{it in 0..15}?:defaultMask
        val sounds=nature.filterIndexed{k,_->mask and (1 shl k)!=0}
        if(sounds.isEmpty())continue
        val limit=(changes.getOrNull(i+1)?.key?:total)-5000
        var start=stage.key+8000
        while(start+15000<=limit){
            val name=sounds[windows.size%sounds.size]
            val end=minOf(limit,start+if(name=="Rain")32000 else 48000)
            windows+=WindowSound(start,end,name)
            start=end+37000
        }
    }
    return windows
}
fun natureGain(sound:String, percent:Int):Float{
    val maximum=when(sound){"Rain"->.080f;"Ocean"->.117f;"Birds","Wind"->.184f;else->0f}
    val position=percent.coerceIn(0,100)/100f
    return maximum*position*position
}
fun natureEnvelope(elapsed:Long,remaining:Long):Float{
    val t=minOf(elapsed/7000f,remaining/6000f).coerceIn(0f,1f)
    return t*t*(3f-2f*t)
}
fun updatedNatureLevel(old:Int)=when(old){0->0;1->35;else->old.coerceIn(50,100)}

// Older versions left the first three volumes unset until a slider was touched.
// Retain those implicit levels on upgrade, including a deliberate mute.
val freshMix = mapOf("volVoice" to 85, "volChime" to 50, "volAUM" to 45, "volBackground" to 35)
fun missingVolumes(saved: Map<String, *>): Map<String, Int> {
    if (saved.isEmpty()) return freshMix
    return freshMix.filterKeys { it !in saved }.mapValues { (key, _) ->
        if (key == "volBackground") 50 else 100
    }
}
