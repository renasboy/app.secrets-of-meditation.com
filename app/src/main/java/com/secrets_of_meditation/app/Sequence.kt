package com.secrets_of_meditation.app

// Persisted section IDs. Slot one belonged to warm-up before the 0.6 migration.
val titles=listOf("Preparation","","Body scan","Breathing","Focus Attention","Mind scan","Closing","Silence","AUM")
val directions=listOf("Toes to head","Head to toes","Both directions","Alternate each session")
data class Recipe(var order:String="2345", var mask:Int=125,var direction:Int=0,var manual:String=""){
    fun enabled(i:Int)=mask and (1 shl i)!=0
    fun ids()=listOf(0)+order.map{it-'0'}+6
    fun encode()="$order|$mask|$direction|$manual"
    fun key(m:Int)="v6,$m,$mask,"
    companion object{
        fun read(s:String?):Recipe{
            val p=s?.split('|')?:return Recipe()
            val bits=p[1].toInt()
            val mask=(bits and 125) or (if(bits and 2!=0) 1 else 0)
            return Recipe(p[0].replace("1",""),mask,p[2].toInt(),if('1' in p[0]) "" else p[3])
        }
    }
}
data class Part(val id:Int,var seconds:Int,val minimum:Int){
    val flexible get()=id in 2..5
}
fun divide(m:Int,r:Recipe):List<Part>{
    require(m in 15..1440)
    val ids=r.ids().filter{r.enabled(it)}
    val middle=ids.filter{it in 2..5}
    val prep=if(0 in ids) minOf(240,180+4*(m-15)) else 0
    val close=if(6 in ids) 120 else 0
    val available=m*60-prep-close
    val result=mutableListOf<Part>()
    if(prep>0)result+=Part(0,prep,prep)
    if(middle.isEmpty())result+=Part(7,available,available)
    else{
        val low=listOf(0,0,180,120,120,180)
        val weights=if(m<=30) listOf(0,0,2,1,1,3) else listOf(0,0,2,1,1,4)
        val base=if(m<=30)low else listOf(0,0,420,240,240,540)
        val free=available-middle.sumOf{base[it]}
        val weight=middle.sumOf{weights[it]}
        val key=r.key(m)
        val saved=if(r.manual.startsWith(key))r.manual.removePrefix(key).split(',').map{it.toInt()} else null
        var left=available
        for(id in middle){
            val n=saved?.get(id)?:if(id==middle.last())left else base[id]+free*weights[id]/weight
            result+=Part(id,n,low[id])
            left-=n
        }
    }
    if(close>0)result+=Part(6,close,close)
    return result
}
fun transfer(a:Part,b:Part,delta:Int){
    val n=delta.coerceIn(a.minimum-a.seconds,b.seconds-b.minimum)
    a.seconds+=n
    b.seconds-=n
}
