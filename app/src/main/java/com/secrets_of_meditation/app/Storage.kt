package com.secrets_of_meditation.app
import android.app.*
import android.content.*
import org.json.JSONObject
import java.time.ZonedDateTime
import java.time.format.DateTimeFormatter

data class Preset(val id:String,val name:String,val duration:Int,val guided:Boolean,val recipe:Recipe,val chant:Int=0,val mind:Boolean=true,val interval:Int=0,val bgParts:String="",val bg:Int=-1){
    fun json()=JSONObject().put("name",name).put("duration",duration).put("guided",guided).put("recipe",recipe.encode()).put("chant",chant).put("mind",mind).put("interval",interval).put("bgParts",bgParts).put("bg",bg).toString()
    fun use(c:Context){
        val edit=c.prefs.edit().putString("recipe",recipe.encode()).putBoolean("guided",guided)
            .putInt("minutes",duration).putInt("opening",chant).putBoolean("mindAum",mind).putString("selected",id).putInt("interval",interval)
        edit.putString("bgParts",bgParts)
        if(interval>0 && interval!=15)edit.putInt("lastInterval",interval)
        if(bg>=0)edit.putInt("bg",bg)
        if(duration !in listOf(15,30,45,60))edit.putInt("other",duration)
        edit.apply()
    }
}
val builtIns=listOf(
    Preset("full","Complete",30,true,Recipe(),1),
    Preset("short","Breath and stillness",15,true,Recipe(mask=105),1),
    Preset("body","Body and breath",15,true,Recipe(mask=77)),
    Preset("mind","Breath and mind",30,true,Recipe(mask=105),1),
    Preset("silent","Quiet hour",60,false,Recipe())
)
fun Context.presets()=prefs.all.keys.filter{it.startsWith("custom.")}.sortedDescending().map{k->
    val j=JSONObject(prefs.getString(k,"{}")!!)
    Preset(k,j.getString("name"),j.getInt("duration").coerceIn(15,180),j.getBoolean("guided"),Recipe.read(j.getString("recipe")),j.getInt("chant"),j.getBoolean("mind"),j.optInt("interval",0).let{if(it>0)it.coerceIn(5,60)else it},
        j.optString("bgParts",""),j.optInt("bg",-1))
}+builtIns
fun Context.reminders()=prefs.all.keys.filter{it.startsWith("alarm.")}.map{k->
    val j=JSONObject(prefs.getString(k,"{}")!!)
    Reminder(k.substringAfter('.').toInt(),j.getInt("days"),j.getInt("minute"),j.getInt("lead"),j.getString("preset"),j.getBoolean("enabled"))
}.sortedBy{it.minute}
fun Context.store(r:Reminder){
    prefs.edit().putString("alarm."+r.id,JSONObject().put("days",r.days).put("minute",r.minute)
        .put("lead",r.lead).put("preset",r.preset).put("enabled",r.enabled).toString()).apply()
    schedule(r)
}
fun Context.schedule(r:Reminder){
    val am=getSystemService(AlarmManager::class.java)
    val intent=Intent(this,ReminderReceiver::class.java).setAction("practice.notify").putExtra("alarmId",r.id)
    val pending=PendingIntent.getBroadcast(this,r.id,intent,PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
    am.cancel(pending)
    if(r.enabled)am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,r.next(ZonedDateTime.now()).toInstant().toEpochMilli(),pending)
}
class ReminderReceiver:BroadcastReceiver(){
    override fun onReceive(c:Context,i:Intent){
        val all=c.reminders()
        if(i.action!="practice.notify"){all.forEach{c.schedule(it)};return}
        val r=all.find{it.id==i.getIntExtra("alarmId",-1) && it.enabled}?:return
        c.schedule(r)
        if(Practice.live!=null)return
        val title=c.presets().find{it.id==r.preset}?.name?:"Meditation"
        val nm=c.getSystemService(NotificationManager::class.java)
        nm.createNotificationChannel(NotificationChannel("reminders","Reminders",NotificationManager.IMPORTANCE_DEFAULT))
        if(!nm.areNotificationsEnabled())return
        val intent=Intent(c,Main::class.java).setAction("practice.open").putExtra("alarmId",r.id)
            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP)
        val tap=PendingIntent.getActivity(c,r.id,intent,PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        val time=java.time.LocalTime.of(r.minute/60,r.minute%60).format(DateTimeFormatter.ofPattern("HH:mm"))
        nm.notify(r.id,Notification.Builder(c,"reminders").setSmallIcon(R.drawable.status)
            .setContentTitle("Secrets of Meditation").setContentText("$title · $time")
            .setContentIntent(tap).setAutoCancel(true).setTimeoutAfter((r.lead+30)*60000L).build())
    }
}

fun SharedPreferences.volume(channel: String): Int {
    val key = "vol$channel"
    return getInt(key, freshMix.getValue(key))
}
