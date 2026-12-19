package com.secrets_of_meditation.app

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.app.NotificationManager
import android.content.Intent
import android.content.res.Configuration
import android.graphics.Color
import android.media.MediaPlayer
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.view.View
import android.view.WindowInsets
import android.view.accessibility.AccessibilityManager
import android.webkit.*
import android.widget.FrameLayout
import org.json.JSONArray
import org.json.JSONObject

/** The UI is shipped in assets/ui. Only that packaged page can call Bridge. */
@Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")
class Main : Activity() {
    private lateinit var page: WebView
    private lateinit var root: FrameLayout
    private val handler = Handler(Looper.getMainLooper())
    private var current: Practice? = null
    private var dismissed: Practice? = null
    private var last = ""
    private var sample: MediaPlayer? = null
    private var sampleKey = ""
    private var temporary = false

    private val pulse = object : Runnable {
        override fun run() {
            sync()
            handler.postDelayed(this, 300L)
        }
    }

    private fun js(text: String) {
        if (!isDestroyed) page.evaluateJavascript(text, null)
    }

    private fun dark() = when (prefs.getInt("theme", 0)) {
        1 -> true
        2 -> false
        else -> (resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) ==
            Configuration.UI_MODE_NIGHT_YES
    }

    private fun style() {
        val bg = Color.parseColor(if (dark()) "#072026" else "#f7f4ec")
        root.setBackgroundColor(bg)
        page.setBackgroundColor(bg)
        window.statusBarColor = bg
        window.navigationBarColor = bg
        window.decorView.systemUiVisibility = if (dark()) 0 else
            View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR or View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR
    }

    private fun migratePreferences() {
        if (!prefs.getBoolean("mix0110", false)) {
            val edit = prefs.edit()
            missingVolumes(prefs.all).forEach { (key, value) -> edit.putInt(key, value) }
            edit.putBoolean("mix0110", true).putBoolean("mix096", true).apply()
        }
        if (!prefs.getBoolean("defaults08", false)) {
            val edit = prefs.edit().putBoolean("defaults08", true)
            val id = prefs.getString("selected", "").orEmpty()
            if (!id.startsWith("custom.") && (id in listOf("full", "mind", "short") ||
                        recipe().mask == 125 || !prefs.contains("opening"))) edit.putInt("opening", 1)
            if (prefs.getInt("minutes", 30) > 180) edit.putInt("minutes", 180)
            if (prefs.getInt("other", 0) > 180) edit.putInt("other", 180)
            edit.apply()
        }
        val interval = prefs.getInt("interval", 0)
        if (interval > 0 && interval != 15) {
            val limited = interval.coerceIn(5, 60)
            prefs.edit().putInt("interval", limited).putInt("lastInterval", limited).apply()
        }
    }

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        migratePreferences()
        root = FrameLayout(this)
        page = WebView(this)
        style()
        if (Build.VERSION.SDK_INT >= 35) {
            root.setOnApplyWindowInsetsListener { view, w ->
                val b = w.getInsets(WindowInsets.Type.systemBars() or
                    WindowInsets.Type.displayCutout() or WindowInsets.Type.ime())
                view.setPadding(b.left, b.top, b.right, b.bottom)
                WindowInsets.CONSUMED
            }
        }
        root.addView(page, FrameLayout.LayoutParams(-1, -1))
        setContentView(root)
        page.settings.apply {
            allowFileAccess = false
            allowContentAccess = false
            blockNetworkLoads = true
            javaScriptEnabled = true
        }
        page.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(v: WebView, r: WebResourceRequest) = true
            override fun onPageFinished(v: WebView, url: String) {
                last = ""
                sync()
            }
        }
        page.addJavascriptInterface(Bridge(), "Native")
        fromReminder(intent)
        page.loadUrl("file:///android_asset/ui/index.html")
    }

    private fun fromReminder(i: Intent) {
        if (i.action != "practice.open" || Practice.live != null) return
        val r = reminders().find { it.id == i.getIntExtra("alarmId", -1) && it.enabled } ?: return
        i.action = null
        presets().find { it.id == r.preset }?.use(this)
        js("window.reloadHome && reloadHome()")
    }

    override fun onNewIntent(i: Intent) {
        super.onNewIntent(i)
        fromReminder(i)
    }

    override fun onBackPressed() = js("window.back && back()")

    override fun onResume() {
        super.onResume()
        last = ""
        handler.post(pulse)
        js("window.notice && notice()")
    }

    override fun onPause() {
        handler.removeCallbacks(pulse)
        stopSample()
        super.onPause()
    }

    override fun onDestroy() {
        handler.removeCallbacksAndMessages(null)
        root.removeView(page)
        page.destroy()
        super.onDestroy()
    }

    private fun sync() {
        val p = Practice.live ?: current ?: return
        if (p === dismissed) return
        dismissed = null
        current = p
        val t = p.clock.elapsed(now()).coerceAtMost(p.clock.total)
        val data = JSONObject().put("t", t).put("total", p.clock.total)
            .put("paused", p.clock.paused).put("practiceTitle", p.practiceTitle)
            .put("guidanceLevels", JSONArray(p.guidanceLevels.toList()))
            .put("done", p.done).put("issue", p.issue)
            .put("stages", JSONArray(p.stages.map { JSONArray(listOf(it.key, it.value)) }))
        val s = data.toString()
        if (s != last) {
            last = s
            js("window.tick && tick($s)")
        }
    }

    private fun previewGain() = if (sampleKey in nature)
        natureGain(sampleKey, prefs.volume("Background"))
    else prefs.volume(sampleKey) / 100f

    private fun stopSample() {
        temporary = false
        sample?.release()
        sample = null
        js("window.sampleDone && sampleDone()")
    }

    private fun preview(key: String, drag: Boolean = false) {
        stopSample()
        if (Practice.live?.clock?.paused == false) return
        val clip = when (key) {
            "Voice" -> "time"
            "Chime" -> "rin"
            "AUM" -> "aum"
            in nature -> "bg_" + key.lowercase()
            else -> return
        }
        val p = MediaPlayer()
        sample = p
        temporary = drag
        sampleKey = key
        try {
            assets.openFd("$clip.ogg").use {
                p.setDataSource(it.fileDescriptor, it.startOffset, it.length)
            }
            p.setOnCompletionListener { if (sample === it) stopSample() }
            p.setOnErrorListener { m, _, _ ->
                if (sample === m) stopSample()
                true
            }
            p.setOnPreparedListener {
                if (sample === it) {
                    val v = previewGain()
                    if (drag && key in nature) it.seekTo(if (key == "Birds") 3300 else 2400)
                    it.setVolume(v, v)
                    it.start()
                    js("sampleDone('$key')")
                }
            }
            p.prepareAsync()
        } catch (_: Exception) {
            stopSample()
        }
    }

    private fun removeAlarm(r: Reminder) {
        schedule(r.copy(enabled = false))
        prefs.edit().remove("alarm." + r.id).apply()
        getSystemService(NotificationManager::class.java).cancel(r.id)
    }

    inner class Bridge {
        @JavascriptInterface
        fun read(): String {
            val obj = JSONObject()
            obj.put("version", packageManager.getPackageInfo(packageName, 0).versionName)
            obj.put("exploring", getSystemService(AccessibilityManager::class.java).isTouchExplorationEnabled)
            prefs.all.forEach { (k, v) -> if ('.' !in k) obj.put(k, v) }
            obj.put("recipe", recipe().encode()).put("dark", dark())
            obj.put("presets", JSONArray(presets().map { JSONObject(it.json()).put("id", it.id) }))
            obj.put("alarms", JSONArray(reminders().map {
                JSONObject(prefs.getString("alarm." + it.id, "{}")!!).put("id", it.id)
            }))
            return obj.toString()
        }

        @JavascriptInterface
        fun parts(m: Int, s: String): String = JSONArray(divide(m, Recipe.read(s)).map {
            JSONArray(listOf(it.id, it.seconds, it.minimum))
        }).toString()

        @JavascriptInterface
        fun save(raw: String) {
            val j = JSONObject(raw)
            val edit = prefs.edit()
            for (k in j.keys()) {
                when (k) {
                    "guidance" -> {
                        if (j.getInt(k) != prefs.getInt(k, 2)) edit.putLong("progress", 0).remove("ask")
                        edit.putInt(k, j.getInt(k))
                    }
                    "volChime", "volVoice", "volAUM", "volBackground", "opening", "lastInterval",
                    "level0", "level2", "level3", "level4", "level5", "level6", "policy",
                    "bg", "other", "theme", "interval", "minutes" -> edit.putInt(k, j.getInt(k))
                    "guided", "ask", "dimTimer", "mindAum" -> edit.putBoolean(k, j.getBoolean(k))
                    "recipe", "bgParts", "selected" -> edit.putString(k, j.getString(k))
                }
            }
            edit.apply()
            runOnUiThread {
                if (j.has("theme")) style()
                if (j.has("bg") || j.has("bgParts")) Practice.live?.configureBackground()
                if (j.has("volBackground") || j.has("volVoice") || j.has("volChime") || j.has("volAUM")) {
                    Practice.live?.refreshVolume()
                    sample?.let { player ->
                        val v = previewGain()
                        player.setVolume(v, v)
                    }
                }
            }
        }

        @JavascriptInterface
        fun preset(action: String, s: String): String {
            val j = JSONObject(s)
            val id = j.optString("id")
            val p = presets().find { it.id == id }
            val custom = p != null && id.startsWith("custom.")
            when (action) {
                "use" -> p?.use(this@Main)
                "save" -> {
                    val key = if (custom) id else "custom." + System.currentTimeMillis()
                    val saved = Preset(key, j.getString("name"), j.getInt("minutes"),
                        j.getBoolean("guided"), Recipe.read(j.getString("recipe")),
                        j.getInt("opening"), true, j.getInt("interval"),
                        j.optString("bgParts", ""), prefs.getInt("bg", 0))
                    prefs.edit().putString(saved.id, saved.json()).apply()
                    saved.use(this@Main)
                }
                "rename" -> if (custom) {
                    prefs.edit().putString(id, p.copy(name = j.getString("name")).json()).apply()
                }
                "delete" -> if (custom) {
                    reminders().filter { it.preset == id }.forEach { removeAlarm(it) }
                    val edit = prefs.edit().remove(id)
                    if (prefs.getString("selected", "") == id) edit.remove("selected")
                    edit.apply()
                }
            }
            return read()
        }

        @JavascriptInterface
        fun alarm(raw: String, remove: Boolean) {
            val j = JSONObject(raw)
            val nextId = maxOf(100, reminders().maxOfOrNull { it.id } ?: 100) + 1
            val r = Reminder(j.optInt("id", nextId), j.getInt("days"), j.getInt("minute"),
                j.getInt("lead"), j.getString("preset"), j.getBoolean("enabled"))
            if (remove) {
                removeAlarm(r)
            } else if (r.days > 0) {
                store(r)
                if (r.enabled && !allowed() && Build.VERSION.SDK_INT >= 33) runOnUiThread {
                    requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1)
                }
            }
        }

        @JavascriptInterface
        fun allowed() = getSystemService(NotificationManager::class.java).areNotificationsEnabled()

        @JavascriptInterface
        fun action(cmd: String, value: String) {
            runOnUiThread {
                if (isDestroyed) return@runOnUiThread
                val p = Practice.live
                when (cmd) {
                    "dragSample" -> if (sample == null) preview(value, true)
                    "releaseSample" -> if (temporary) stopSample()
                    "resume" -> { stopSample(); p?.resume() }
                    "sample" -> preview(value)
                    "end" -> {
                        dismissed = p
                        p?.finishPlayback()
                        current = null
                        last = ""
                    }
                    "exit" -> moveTaskToBack(true)
                    "seek" -> p?.seek(value.toLong())
                    "pause" -> p?.pause()
                    "start" -> if (p == null) {
                        stopSample()
                        current = null
                        last = ""
                        startForegroundService(Intent(this@Main, Practice::class.java)
                            .putExtra("minutes", prefs.getInt("minutes", 30))
                            .putExtra("guided", prefs.getBoolean("guided", true))
                            .putExtra("opening", prefs.getInt("opening", 1)))
                    }
                    "notifications" -> startActivity(Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                        .putExtra(Settings.EXTRA_APP_PACKAGE, packageName))
                }
                sync()
            }
        }
    }
}
