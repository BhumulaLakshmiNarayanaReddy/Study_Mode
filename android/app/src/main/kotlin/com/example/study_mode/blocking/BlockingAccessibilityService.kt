package com.example.study_mode.blocking

import android.accessibilityservice.AccessibilityService
import android.accessibilityservice.AccessibilityServiceInfo
import android.app.KeyguardManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.graphics.Color
import android.graphics.PixelFormat
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.provider.Settings
import android.util.Log
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.view.accessibility.AccessibilityEvent
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

class BlockingAccessibilityService : AccessibilityService() {

    private var windowManager: WindowManager? = null
    private var overlayView: View? = null
    private var isOverlayShowing = false
    private var isOverlayPending = false
    private var currentBlockedPackage: String? = null
    private var lastExitTimestamp: Long = 0L
    private val mainHandler = Handler(Looper.getMainLooper())
    private var cachedLauncherPackage: String? = null

    private var lastCacheUpdateMs: Long = 0L
    private var cachedSessionActive: Boolean = false
    private var cachedBlockedPackages: Set<String> = emptySet()

    private val unifiedReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            when (intent?.action) {
                Intent.ACTION_SCREEN_OFF,
                Intent.ACTION_USER_PRESENT -> removeBlockingOverlay()
                ACTION_CHECK_FOREGROUND -> forceCheckForegroundNow()
            }
        }
    }

    companion object {
        const val TAG = "BlockingAccessibilityService"
        const val PREFS_NAME = "FlutterSharedPreferences"
        const val KEY_ACTIVE_SESSION = "flutter.is_session_active"
        const val KEY_SESSION_ACTIVE = "flutter.is_session_active"
        const val KEY_IS_PAUSED = "flutter.is_session_paused"
        const val KEY_SESSION_ID = "flutter.session_id"
        const val KEY_IS_STRICT = "flutter.session_strict_mode"
        const val KEY_SESSION_END_TIME = "flutter.session_end_time_millis"
        const val KEY_END_TIME = "flutter.session_end_time_millis"
        const val KEY_BLOCKED_PACKAGES = "flutter.blocked_packages"
        const val KEY_BLOCKED_APPS = "flutter.blocked_packages"

        const val ACTION_CHECK_FOREGROUND = "com.example.study_mode.CHECK_FOREGROUND_BLOCKING"

        @Volatile
        @JvmStatic
        var isServiceRunning = false
            private set

        @Volatile
        private var instance: BlockingAccessibilityService? = null

        fun getInstance(): BlockingAccessibilityService? = instance

        fun checkForegroundAppNow() {
            instance?.forceCheckForegroundNow()
        }
    }

    override fun onServiceConnected() {
        try {
            super.onServiceConnected()

            windowManager = getSystemService(Context.WINDOW_SERVICE) as WindowManager
            val filter = IntentFilter().apply {
                addAction(Intent.ACTION_SCREEN_OFF)
                addAction(Intent.ACTION_USER_PRESENT)
                addAction(ACTION_CHECK_FOREGROUND)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                registerReceiver(unifiedReceiver, filter, Context.RECEIVER_NOT_EXPORTED)
            } else {
                @Suppress("DEPRECATION")
                registerReceiver(unifiedReceiver, filter)
            }
            isServiceRunning = true
            instance = this
            Log.d(TAG, "BlockingAccessibilityService connected")
        } catch (t: Throwable) {
            Log.e(TAG, "onServiceConnected failed", t)
        }
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        try {
            processEvent(event)
        } catch (t: Throwable) {
            Log.e(TAG, "onAccessibilityEvent error", t)
            removeBlockingOverlay()
        }
    }

    private fun processEvent(event: AccessibilityEvent?) {
        if (event == null) return

        val eventType = event.eventType
        if (eventType != AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED &&
            eventType != AccessibilityEvent.TYPE_WINDOWS_CHANGED
        ) {
            return
        }

        if (isScreenOffOrLocked()) {
            if (isOverlayShowing || isOverlayPending) removeBlockingOverlay()
            return
        }

        if (System.currentTimeMillis() - lastExitTimestamp < 450L) return

        val activePkg = (event.packageName
          ?: try { rootInActiveWindow?.packageName } catch (_: Throwable) { null })
          ?.toString()
          ?.trim()
          ?: return

        if (activePkg.isEmpty() ||
            activePkg == packageName ||
            activePkg == "com.android.systemui" ||
            activePkg == getDefaultLauncherPackage()
        ) {
            return
        }

        refreshStateCacheIfNeeded()

        if (!cachedSessionActive) {
            if (isOverlayShowing || isOverlayPending) removeBlockingOverlay()
            return
        }

        Log.d(TAG, "event pkg=$activePkg active=$cachedSessionActive blocked=$cachedBlockedPackages")

        if (cachedBlockedPackages.contains(activePkg)) {
            if ((!isOverlayShowing && !isOverlayPending) || currentBlockedPackage != activePkg) {
                isOverlayPending = true
                currentBlockedPackage = activePkg
                showBlockingOverlay(activePkg)
            }
        }
    }

    private fun refreshStateCacheIfNeeded() {
        val now = System.currentTimeMillis()
        if (now - lastCacheUpdateMs < 250L) return
        lastCacheUpdateMs = now

        val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val isActive = prefs.getBoolean(KEY_ACTIVE_SESSION, false)
        val isPaused = prefs.getBoolean(KEY_IS_PAUSED, false)
        val endTime = prefs.getLong(KEY_SESSION_END_TIME, 0L)
        cachedSessionActive = isActive && !isPaused && now < endTime

        if (!cachedSessionActive) {
            cachedBlockedPackages = emptySet()
            return
        }

        val rawJson = prefs.getString(KEY_BLOCKED_PACKAGES, "[]") ?: "[]"
        if (rawJson == "[]" || rawJson.isBlank()) {
            cachedBlockedPackages = emptySet()
            return
        }

        cachedBlockedPackages = try {
            val jsonArray = org.json.JSONArray(rawJson)
            val result = mutableSetOf<String>()
            for (i in 0 until jsonArray.length()) {
                val pkg = jsonArray.optString(i).trim()
                if (pkg.isNotEmpty()) result.add(pkg)
            }
            result
        } catch (_: Exception) {
            rawJson.removeSurrounding("[")
                .removeSurrounding("]")
                .replace("\"", "")
                .split(",")
                .map { it.trim() }
                .filter { it.isNotEmpty() }
                .toSet()
        }
    }

    fun forceCheckForegroundNow() {
        mainHandler.post {
            lastCacheUpdateMs = 0L
            checkAndBlockCurrentForeground()
        }
    }

    private fun checkAndBlockCurrentForeground() {
        if (isScreenOffOrLocked()) return

        val activePkg = try { rootInActiveWindow?.packageName } catch (_: Throwable) { null }
            ?.toString()
            ?.trim()
            ?: return

        if (activePkg.isEmpty() ||
            activePkg == packageName ||
            activePkg == "com.android.systemui" ||
            activePkg == getDefaultLauncherPackage()
        ) {
            return
        }

        refreshStateCacheIfNeeded()
        if (!cachedSessionActive) return

        if (cachedBlockedPackages.contains(activePkg)) {
            if ((!isOverlayShowing && !isOverlayPending) || currentBlockedPackage != activePkg) {
                isOverlayPending = true
                currentBlockedPackage = activePkg
                showBlockingOverlay(activePkg)
            }
        }
    }

    private fun isScreenOffOrLocked(): Boolean {
        return try {
            val powerManager = getSystemService(Context.POWER_SERVICE) as? PowerManager
            val keyguardManager = getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
            (powerManager != null && !powerManager.isInteractive) ||
                (keyguardManager != null && keyguardManager.isKeyguardLocked)
        } catch (_: Throwable) {
            false
        }
    }

    private fun getDefaultLauncherPackage(): String? {
        if (cachedLauncherPackage != null) return cachedLauncherPackage
        return try {
            val intent = Intent(Intent.ACTION_MAIN).apply { addCategory(Intent.CATEGORY_HOME) }
            val resolveInfo = packageManager.resolveActivity(intent, PackageManager.MATCH_DEFAULT_ONLY)
            cachedLauncherPackage = resolveInfo?.activityInfo?.packageName
            cachedLauncherPackage
        } catch (_: Throwable) {
            null
        }
    }

    private fun showBlockingOverlay(blockedPkg: String) {
        mainHandler.post {
            try {
                if (isOverlayShowing && overlayView != null) {
                    isOverlayPending = false
                    return@post
                }

                // Always exit the blocked app to Home first so it cannot run in foreground
                lastExitTimestamp = System.currentTimeMillis()
                performGlobalAction(GLOBAL_ACTION_HOME)

                if (!Settings.canDrawOverlays(this)) {
                    isOverlayPending = false
                    currentBlockedPackage = null
                    return@post
                }

                val appLabel = try {
                    val info = packageManager.getApplicationInfo(blockedPkg, 0)
                    packageManager.getApplicationLabel(info).toString()
                } catch (_: Exception) {
                    "This app"
                }

                val layout = LinearLayout(this).apply {
                    orientation = LinearLayout.VERTICAL
                    gravity = Gravity.CENTER
                    setBackgroundColor(Color.parseColor("#F50F172A"))
                    setPadding(64, 64, 64, 64)
                }

                val title = TextView(this).apply {
                    text = "Focus Mode Active"
                    textSize = 26f
                    setTextColor(Color.WHITE)
                    gravity = Gravity.CENTER
                }

                val subtitle = TextView(this).apply {
                    text = "$appLabel is blocked during your study session."
                    textSize = 16f
                    setTextColor(Color.parseColor("#CBD5E1"))
                    gravity = Gravity.CENTER
                    setPadding(0, 24, 0, 48)
                }

                val exitButton = Button(this).apply {
                    text = "Continue Focusing"
                    setOnClickListener {
                        lastExitTimestamp = System.currentTimeMillis()
                        performGlobalAction(GLOBAL_ACTION_HOME)
                        removeBlockingOverlay()
                    }
                }

                layout.addView(title)
                layout.addView(subtitle)
                layout.addView(exitButton)

                val params = WindowManager.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                            WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON,
                    PixelFormat.TRANSLUCENT
                ).apply {
                    gravity = Gravity.CENTER
                }

                if (overlayView != null) {
                    try { windowManager?.removeViewImmediate(overlayView) } catch (_: Throwable) {}
                    overlayView = null
                }
                windowManager?.addView(layout, params)
                overlayView = layout
                isOverlayShowing = true
                isOverlayPending = false
            } catch (t: Throwable) {
                Log.e(TAG, "showBlockingOverlay error", t)
                isOverlayShowing = false
                isOverlayPending = false
                overlayView = null
            }
        }
    }

    private fun removeBlockingOverlay() {
        mainHandler.post {
            try {
                if (overlayView != null) {
                    try {
                        windowManager?.removeViewImmediate(overlayView)
                    } catch (_: Throwable) {
                    }
                    overlayView = null
                }
            } catch (t: Throwable) {
                Log.e(TAG, "removeBlockingOverlay error", t)
            } finally {
                isOverlayShowing = false
                isOverlayPending = false
                currentBlockedPackage = null
            }
        }
    }

    override fun onInterrupt() {
        removeBlockingOverlay()
    }

    override fun onUnbind(intent: Intent?): Boolean {
        isServiceRunning = false
        instance = null
        removeBlockingOverlay()
        return true
    }

    override fun onRebind(intent: Intent?) {
        super.onRebind(intent)
        isServiceRunning = true
        instance = this
        forceCheckForegroundNow()
    }

    override fun onDestroy() {
        try { unregisterReceiver(unifiedReceiver) } catch (_: Throwable) {}
        removeBlockingOverlay()
        instance = null
        isServiceRunning = false
        super.onDestroy()
    }
}