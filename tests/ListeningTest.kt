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
        check(aums.size==when(m){15->3;30->if(level==2)5 else 6;else->10})
        val main=aums.take(when(m){15->3;30->5;else->7})
        check(main.takeLast(3).zipWithNext{a,b->b.at-a.at} == listOf(26000L,28000L))
        if (aums.size>main.size) {
            check(chime.at-aums.last().at==30000L)
            check(plan.stages[chime.at-10000]=="Quiet rest")
            check(aums[main.size].at-main.last().at>=60000L)
        }
        check(cues.takeLast(4).map{it.clip}==listOf("closing_raise","closing_bows","open","thanks"))
        check(program(m,false,true,Recipe(),false,guidance).events.none{it.clip=="aum"})
        val relaxed=cues.filter{it.clip in setOf("tension_area","tension_dissolve")}
        check(relaxed.take(3).all{it.clip=="tension_area"})
        check(relaxed.drop(3).all{it.clip=="tension_dissolve"})
        check(cues.any{it.clip=="column"}==(level==2 || level==1 && m!=15))
        check(cues.any{it.clip=="rub_short"}==(level==0))
        for(name in listOf("adjust","eyes","rub","one_by_one","rest","pace"))
            check(cues.any{it.clip==name}==(level>0))
        check(cues.single{it.clip=="lower"}.at-cues.single{it.clip=="crown_lift"}.at==10000L)
        if(level==0) check(relaxed.isEmpty())
        else if(level==1 && m>=30) check(relaxed.size==3)
        else if(level==2 && m>=45) check(relaxed.size==5)
        for ((a,b) in cues.zipWithNext()) {
            if(b.clip in setOf("filled_light","glowing"))
                check(b.at-a.at-durations.getValue(a.clip) in 2000L..3000L)
        }
        if(m==60){
            val total=m*60000L
            val bells=plan.withIntervals(total,0).events.filter{it.clip=="rin"}
            check(bells.map{it.at}==listOf(240000L,1110000L,1575000L,2040000L,3480000L))
            check(plan.withIntervals(total,-1).events.none{it.clip=="rin"})
            val custom=plan.withIntervals(total,15).events.filter{it.clip=="rin"}
            check(custom.all{it.at%900000L==0L && it !in bells})
            val silent=program(m,false,false,Recipe(),false,guidance)
            check(silent.withIntervals(total,15).events.map{it.at}==listOf(900000L,1800000L,2700000L,total))
            check(cues.first{it.clip=="wandering"}.at<cues.first{it.clip=="present"}.at)
            for(direction in 0..3)for(reverse in listOf(false,true)){
                val scan=program(m,true,true,Recipe(direction=direction),reverse,guidance).events
                val bridges=scan.filter{it.clip=="up_arms" || it.clip=="down_arms"}
                val expected=when{
                    direction==2 -> listOf("up_arms","down_arms")
                    direction==1 || direction==3 && reverse -> listOf("down_arms")
                    else -> listOf("up_arms")
                }
                check(bridges.map{it.clip}==expected.filterNot{level==0 && it=="up_arms"})
                for(bridge in bridges){
                    val j=scan.indexOf(bridge)
                    val hands=setOf("part_hands","part_fingertips")
                    val neck=setOf("part_head","part_neck")
                    val up=bridge.clip=="up_arms"
                    check(scan[j-1].clip in (if(up)hands else neck))
                    check(scan[j+1].clip in (if(up)neck else hands))
                    check(bridge.at+durations.getValue(bridge.clip)<scan[j+1].at)
                }
            }
            check(cues.count{it.clip=="exhale_release"}==1)
            for(cue in relaxed){
                val part=cues[cues.indexOf(cue)-1]
                check(cue.at-part.at-durations.getValue(part.clip)>=5000)
            }
            val threshold=3000L*60000
            check(plan.withInvitation(threshold-1,0)==plan)
            check(plan.withInvitation(threshold,3)==plan)
            for(i in 0..2)check(plan.withInvitation(threshold,i).events.takeLast(3).map{it.clip}==
                listOf("open","independent","thanks"))
        }
        if(m==60 && level==2) {
            check(cues.count{it.clip=="filled_light"}==1 && cues.count{it.clip=="glowing"}==1)
            check(cues.none{it.clip=="empty" || it.clip=="resume"} && cues.count{it.clip=="quietly"}==1)
            for (cue in cues.filter{it.clip in setOf("tension_area","tension_dissolve","filled_light","glowing","aum","rin","closing_bows","thanks")}) {
                println("%02d:%02d  %s".format(cue.at/60000, cue.at/1000%60, cue.clip))
            }
        }
    }
    println("Mix migration and the 12 listening plans passed")
}
