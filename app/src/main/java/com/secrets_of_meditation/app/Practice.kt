package com.secrets_of_meditation.app

import android.app.*
import android.content.*
import android.media.*
import android.os.*

fun now()=SystemClock.elapsedRealtime()
val Context.prefs get()=getSharedPreferences("practice",Context.MODE_PRIVATE)

fun Context.recipe()=Recipe.read(prefs.getString("recipe",null))

class Practice:Service() {
    companion object { var live:Practice?=null; private set }
    lateinit var clock:Clock
    var practiceTitle=""
    var guidanceLevels=IntArray(7)
    var guided=false
    var done=false
    var issue=""
    val stages=sortedMapOf<Long,String>()
    private val cues=mutableListOf<Cue>()
    private var next=0
    private var audio:MediaPlayer?=null
    private val handler=Handler(Looper.getMainLooper())
    private val manager by lazy { getSystemService(AudioManager::class.java) }
    private val attrs=AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA)
        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build()
    private val focus=AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
        .setAudioAttributes(attrs).setWillPauseWhenDucked(true)
        .setOnAudioFocusChangeListener { if(it<0) pause() }.build()
    private val lock by lazy { getSystemService(PowerManager::class.java)
        .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK,"Meditation:session").apply { setReferenceCounted(false) } }
    private val unplug=object:BroadcastReceiver(){
        override fun onReceive(c:Context,i:Intent){ pause() }
    }
    override fun onBind(i:Intent):IBinder?=null
    private fun notification(){
        val nm=getSystemService(NotificationManager::class.java)
        nm.createNotificationChannel(NotificationChannel("session","Meditation",NotificationManager.IMPORTANCE_LOW))
        val back=PendingIntent.getActivity(this,0,Intent(this,Main::class.java),PendingIntent.FLAG_IMMUTABLE)
        startForeground(1,Notification.Builder(this,"session").setSmallIcon(R.drawable.status)
            .setContentTitle("Secrets of Meditation")
            .setContentText(if(clock.paused) "Paused" else if(guided) "Guided meditation" else "Silent timer")
            .setContentIntent(back).setOngoing(true).setOnlyAlertOnce(true).build())
    }
    override fun onStartCommand(i:Intent?,flags:Int,id:Int):Int{
        if(i==null || live!=null) return START_NOT_STICKY
        guided=i.getBooleanExtra("guided",false)
        val duration=i.getIntExtra("minutes",30).coerceIn(15,180)
        clock=Clock(duration*60000L,now())
        notification()
        val r=recipe()
        val opening=i.getIntExtra("opening",0)
        val rule=IntArray(7){prefs.getInt("level$it",-1).let{n->if(n<0)prefs.getInt("guidance",2) else n}}
        val selected=program(duration,opening>0,guided,r,prefs.getBoolean("reverse",false),rule)
            .withInvitation(prefs.getLong("total",0),prefs.getInt("invitations",0))
        stages.clear()
        stages.putAll(selected.stages)
        guidanceLevels=rule
        val presetId=prefs.getString("selected","")
        val exercises=stages.values.filter{titles.indexOf(it) in 2..5}
        practiceTitle=presets().find{it.id==presetId}?.name?:when{
            !guided -> "Silent timer"
            exercises.size==4 -> "Complete"
            exercises.size==1 -> exercises.first()
            exercises.isEmpty() -> "Silence"
            else -> "${exercises.size} exercises"
        }
        cues.clear()
        cues.addAll(selected.withIntervals(clock.total,prefs.getInt("interval",0)).softened(clock.total).events)
        val filter=IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY)
        if(Build.VERSION.SDK_INT>=33) registerReceiver(unplug,filter,Context.RECEIVER_NOT_EXPORTED)
        else registerReceiver(unplug,filter)
        configureBackground()
        live=this
        resume()
        return START_NOT_STICKY
    }

    private var ambient:MediaPlayer?=null
    private var ambientStart=0L
    private var ambientWindow:WindowSound?=null
    private var lastGain=0f
    private var playing:Cue?=null
    private var windows=emptyList<WindowSound>()

    private fun releaseAmbient(){
        ambient?.release()
        ambient=null
        ambientWindow=null
        lastGain=0f
    }

    fun configureBackground(){
        val global=prefs.getInt("bg",0)
        val local=if(guided)prefs.getString("bgParts","").orEmpty() else ""
        windows=soundWindows(stages,clock.total,global,local)
        if(ambientWindow !in windows)releaseAmbient()
    }

    private fun updateAmbient(t:Long){
        val w=windows.firstOrNull{t>=it.start && t<it.end}
        if(w==null){
            if(ambientWindow!=null)releaseAmbient()
            return
        }
        if(ambientWindow!=w){
            releaseAmbient()
            ambientWindow=w
            if(w.end-t<5000)return
            val player=MediaPlayer()
            ambient=player
            try{
                player.setAudioAttributes(attrs)
                assets.openFd("bg_"+w.sound.lowercase()+".ogg").use{
                    player.setDataSource(it.fileDescriptor,it.startOffset,it.length)
                }
                player.setOnErrorListener { m,_,_->
                    if(m===ambient){
                        ambient=null
                        m.release()
                        issue="Background sound unavailable"
                    }
                    true
                }
                player.setVolume(0f,0f)
                player.prepare()
                ambientStart=t
                player.start()
            }catch(e:Exception){
                player.release()
                ambient=null
                issue="Background sound unavailable"
            }
        }
        lastGain=natureEnvelope(t-ambientStart,w.end-t)
        val v=natureGain(w.sound,prefs.volume("Background"))*lastGain
        ambient?.setVolume(v,v)
    }
    fun refreshVolume(){
        val bg=lastGain*natureGain(ambientWindow?.sound.orEmpty(),prefs.volume("Background"))
        ambient?.setVolume(bg,bg)
        val cue=playing?:return
        val key=when(cue.clip){"rin"->"Chime";"aum"->"AUM";else->"Voice"}
        val v=cue.volume*prefs.volume(key)/100f
        audio?.setVolume(v,v)
    }

    private fun play(cue:Cue){
        audio?.release()
        val p=MediaPlayer()
        audio=p
        playing=cue
        try{
            p.setAudioAttributes(attrs)
            assets.openFd(cue.clip+".ogg").use {p.setDataSource(it.fileDescriptor,it.startOffset,it.length)}
            val key=when(cue.clip){"rin"->"Chime";"aum"->"AUM";else->"Voice"}
            val gain=cue.volume*prefs.volume(key)/100f
            p.setVolume(gain,gain)
            p.setOnErrorListener { _,_,_->issue="Audio unavailable"; true }
            p.prepare()
            p.start()
            if(cue.clip=="independent" && gain>0f)invited=true
        }catch(e:Exception){ issue="Audio unavailable";p.release();audio=null }
    }
    private var invited=false
    private val tick=object:Runnable{
        override fun run(){
            if(done || clock.paused) return
            val t=clock.elapsed(now())
            updateAmbient(t)
            while(next<cues.size && cues[next].at<=t){
                val cue=cues[next++]
                if(cue.at==clock.total || t-cue.at<1500) play(cue)
            }
            if(t>=clock.total){
                done=true
                if(invited)prefs.edit().putInt("invitations",prefs.getInt("invitations",0)+1).apply()
                prefs.edit().putLong("total",prefs.getLong("total",0)+clock.active(now())).apply()
                val level=prefs.getInt("guidance",2)
                val practice=prefs.getLong("progress",0)+clock.active(now())
                val policy=prefs.getInt("policy",1)
                val due=practice>=threshold(level) && policy!=0
                val edit=prefs.edit().putLong("progress",if(due)0L else practice)
                if(due && policy==2)edit.putInt("guidance",level-1)
                if(due && policy==1)edit.putBoolean("ask",true)
                edit.apply()
                if(guided && recipe().direction==3 && recipe().enabled(2))
                    prefs.edit().putBoolean("reverse",!prefs.getBoolean("reverse",false)).apply()
                handler.postDelayed({finishPlayback()},if(cues.lastOrNull()?.at==clock.total) 12500L else 0L)
            } else handler.postDelayed(this, minOf(if(ambient!=null && lastGain<1f)150L else 1000L,(cues.getOrNull(next)?.at?:clock.total)-t))
        }
    }
    fun seek(position:Long){
        if(done || live!==this) return
        val target=position.coerceIn(0L,clock.total-1000L)
        handler.removeCallbacks(tick)
        audio?.release()
        audio=null
        heldAudio=false
        releaseAmbient()
        clock.seek(now(),target)
        // Skip any partially played phrase. Resume at the next complete cue.
        next=cues.indexOfFirst{it.at>=target}.let{if(it<0)cues.size else it}
        if(!clock.paused){
            lock.acquire(clock.total-target+20000L)
            tick.run()
        }
    }
    private var heldAudio=false
    fun pause(){
        if(done || clock.paused) return
        clock.pause(now())
        handler.removeCallbacks(tick)
        heldAudio=audio?.isPlaying==true
        if(heldAudio) audio?.pause()
        if(ambient?.isPlaying==true)ambient?.pause()
        if(lock.isHeld) lock.release()
        manager.abandonAudioFocusRequest(focus)
        notification()
    }
    fun resume(){
        if(done) return
        if(manager.requestAudioFocus(focus)!=AudioManager.AUDIOFOCUS_REQUEST_GRANTED){
            clock.pause(now()); issue="Audio busy. Try Resume."; notification();return
        }
        issue=""
        lock.acquire(clock.total-clock.elapsed(now())+20000L)
        clock.resume(now())
        if(heldAudio) audio?.start()
        if(ambientWindow!=null)ambient?.start()
        heldAudio=false
        notification()
        handler.removeCallbacks(tick)
        tick.run()
    }
    fun finishPlayback(){
        releaseAmbient()
        handler.removeCallbacksAndMessages(null)
        audio?.release();audio=null
        if(lock.isHeld) lock.release()
        manager.abandonAudioFocusRequest(focus)
        stopForeground(STOP_FOREGROUND_REMOVE)
        stopSelf()
    }
    override fun onDestroy(){
        releaseAmbient()
        if(live===this){
            live=null
            unregisterReceiver(unplug)
            handler.removeCallbacksAndMessages(null)
            audio?.release(); audio=null
            if(lock.isHeld) lock.release()
            manager.abandonAudioFocusRequest(focus)
        }
        super.onDestroy()
    }
}
