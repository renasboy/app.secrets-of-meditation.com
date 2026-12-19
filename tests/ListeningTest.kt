import com.secrets_of_meditation.app.*
import java.io.File

fun main() {
    check(missingVolumes(emptyMap<String,Int>()) == mapOf("volVoice" to 85,
        "volChime" to 50, "volAUM" to 45, "volBackground" to 35))
    val upgraded = mapOf("volVoice" to 83, "volChime" to 51, "volAUM" to 45, "volBackground" to 0)
    check(missingVolumes(upgraded).isEmpty())
    check(missingVolumes(mapOf("mix096" to true, "volBackground" to 38)) ==
        mapOf("volVoice" to 100, "volChime" to 100, "volAUM" to 100))

    val durations=File("build/checks/durations.txt").readLines().associate {
        val (key,len) = it.split(" ")
        key to len.toLong()
    }
    for (m in listOf(15,30,45,60)) for (level in 0..2) {
        val guidance=IntArray(7){level}
        val plan=program(m,true,true,Recipe(),false,guidance)
        val cues=plan.events
        val chime=cues.last{it.clip=="rin"}
        val aums=cues.filter{it.clip=="aum"}
        check("Visualization" in plan.stages.values)
        check(chime.at==(m-2)*60000L)
        check(aums.size==when(m){15->3;30->if(level==2)5 else 6;else->9})
        val main=aums.take(when(m){15->3;30->5;else->7})
        check(main.takeLast(3).zipWithNext{a,b->b.at-a.at} == listOf(26000L,28000L))
        if (aums.size>main.size) {
            check(chime.at-aums.last().at==30000L)
            check(plan.stages[chime.at-10000]=="Quiet rest")
            check(aums[main.size].at-main.last().at>=60000L)
        }
        check(cues.takeLast(4).map{it.clip}==listOf("closing_raise","closing_bows","open","thanks"))
        check(program(m,false,true,Recipe(),false,guidance).events.none{it.clip=="aum"})
        val relaxed=cues.filter{it.clip=="tension_dissolve"}
        if(level!=2) check(relaxed.isEmpty())
        else if(m>=30) check(relaxed.size==5)
        for ((a,b) in cues.zipWithNext()) {
            if(b.clip in setOf("filled_light","glowing","tension_dissolve"))
                check(b.at-a.at-durations.getValue(a.clip) in 2000L..3000L)
        }
        if(m==60 && level==2) {
            check(cues.count{it.clip=="filled_light"}==1 && cues.count{it.clip=="glowing"}==1)
            check(cues.count{it.clip=="empty"}==1 && cues.count{it.clip=="quietly"}==1)
            for (cue in cues.filter{it.clip in setOf("tension_dissolve","filled_light","glowing","aum","rin","closing_bows","thanks")}) {
                println("%02d:%02d  %s".format(cue.at/60000, cue.at/1000%60, cue.clip))
            }
        }
    }
    println("Mix migration and the 12 listening plans passed")
}
