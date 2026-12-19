package com.secrets_of_meditation.app

class Clock(val total:Long, now:Long) {
    private var since=now
    private var bank=0L
    private var practiced=0L
    var paused=false
        private set
    private fun interval(now:Long)=if(paused) 0L else (now-since).coerceIn(0L,total-bank)
    fun elapsed(now:Long)=bank+interval(now)
    fun active(now:Long)=practiced+interval(now)
    fun seek(now:Long,position:Long){
        practiced+=interval(now)
        bank=position.coerceIn(0L,total)
        since=now
    }
    fun pause(now:Long) {
        seek(now,elapsed(now))
        paused=true
    }
    fun resume(now:Long) {
        if(paused) since=now
        paused=false
    }
}
