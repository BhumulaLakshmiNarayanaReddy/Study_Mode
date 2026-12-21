package com.example.study_mode.service

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.CountDownTimer
import android.os.IBinder
import android.util.Log
import androidx.core.app.NotificationCompat
import com.example.study_mode.MainActivity
import com.example.study_mode.blocking.BlockingAccessibilityService
import org.json.JSONArray

class FocusForegroundService : Service() {

    private var countDownTimer: CountDownTimer? = null
    private var endTimeMillis: Long = 0L
    private var totalDurationMillis: Long = 0L
    private var remainingWhenPausedMillis: Long = 0L
    private var isStrictMode: Boolean = false
    private var allowPause: Boolean = true
    private var sessionId: Long = 0L

    companion object {
        const val TAG = "FocusForegroundService"
        const val CHANNEL_ID = "study_mode_focus_channel"
        const val NOTIFICATION_ID = 1001

        const val PREFS_NAME = BlockingAccessibilityService.PREFS_NAME
        const val KEY_SESSION_ACTIVE = BlockingAccessibilityService.KEY_ACTIVE_SESSION
        const val KEY_ACTIVE_SESSION = KEY_SESSION_ACTIVE
        const val KEY_SESSION_END_TIME = BlockingAccessibilityService.KEY_SESSION_END_TIME
        const val KEY_END_TIME = KEY_SESSION_END_TIME
        const val KEY_IS_PAUSED = BlockingAccessibilityService.KEY_IS_PAUSED
        const val KEY_PAUSED = KEY_IS_PAUSED
        const val KEY_SESSION_ID = BlockingAccessibilityService.KEY_SESSION_ID
        const val KEY_IS_STRICT = BlockingAccessibilityService.KEY_IS_STRICT
        const val KEY_TOTAL_DURATION = "flutter.session_total_duration_millis"
        const val KEY_REMAINING_WHEN_PAUSED = "flutter.session_remaining_when_paused"
        const val KEY_ALLOW_PAUSE = "flutter.session_allow_pause"
        const val KEY_LAST_COMPLETED_SESSION_ID = "flutter.last_completed_session_id"

        const val ACTION_START = "ACTION_START_FOCUS"
        const val ACTION_STOP = "ACTION_STOP_FOCUS"
        const val ACTION_PAUSE = "ACTION_PAUSE_FOCUS"
        const val ACTION_RESUME = "ACTION_RESUME_FOCUS"

        const val EXTRA_DURATION = "duration"
        const val EXTRA_DURATION_MILLIS = "duration_millis"
        const val EXTRA_SESSION_ID = "sessionId"
        const val EXTRA_BLOCKED_PACKAGES = "blockedPackages"
        const val EXTRA_IS_STRICT = "isStrict"
        const val EXTRA_STRICT_MODE = "strict_mode"
        const val EXTRA_ALLOW_PAUSE = "allowPause"
    }

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        try {
            val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)

            when (intent?.action) {
                ACTION_START -> {
                    val duration = intent.getLongExtra(
                        EXTRA_DURATION,
                        intent.getLongExtra(EXTRA_DURATION_MILLIS, 25 * 60 * 1000L)
                    )
                    sessionId = intent.getLongExtra(EXTRA_SESSION_ID, System.currentTimeMillis())
                    isStrictMode = intent.getBooleanExtra(
                        EXTRA_IS_STRICT,
                        intent.getBooleanExtra(EXTRA_STRICT_MODE, false)
                    )
                    allowPause = intent.getBooleanExtra(EXTRA_ALLOW_PAUSE, !isStrictMode)
                    val blockedList = intent.getStringArrayListExtra(EXTRA_BLOCKED_PACKAGES)

                    totalDurationMillis = duration
                    endTimeMillis = System.currentTimeMillis() + totalDurationMillis

                    val editor = prefs.edit()
                        .putBoolean(KEY_SESSION_ACTIVE, true)
                        .putBoolean(KEY_PAUSED, false)
                        .putLong(KEY_SESSION_ID, sessionId)
                        .putLong(KEY_END_TIME, endTimeMillis)
                        .putLong(KEY_TOTAL_DURATION, totalDurationMillis)
                        .putLong(KEY_REMAINING_WHEN_PAUSED, 0L)
                        .putBoolean(KEY_IS_STRICT, isStrictMode)
                        .putBoolean(KEY_ALLOW_PAUSE, allowPause)

                    if (blockedList != null && blockedList.isNotEmpty()) {
                        val cleaned = blockedList.map { it.trim() }.filter { it.isNotEmpty() }
                        val json = if (cleaned.isEmpty()) "[]" else JSONArray(cleaned).toString()
                        editor.putString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, json)
                    }
                    editor.commit() // Use commit for synchronous write

                    // Ensure notification is shown immediately
                    val notification = buildNotification(totalDurationMillis, false)
                    startCompatForeground(notification)
                    startTimer(totalDurationMillis)

                    // Immediately notify BlockingAccessibilityService to close active blocked apps
                    sendBroadcast(
                        Intent(BlockingAccessibilityService.ACTION_CHECK_FOREGROUND).setPackage(packageName)
                    )
                    BlockingAccessibilityService.checkForegroundAppNow()
                }
                ACTION_PAUSE -> {
                    if (!isStrictMode && allowPause) {
                        countDownTimer?.cancel()
                        remainingWhenPausedMillis = (endTimeMillis - System.currentTimeMillis()).coerceAtLeast(0L)
                        prefs.edit()
                            .putBoolean(KEY_PAUSED, true)
                            .putLong(KEY_REMAINING_WHEN_PAUSED, remainingWhenPausedMillis)
                            .apply()

                        updateNotificationSafe(buildNotification(remainingWhenPausedMillis, true))
                    }
                }

                ACTION_RESUME -> {
                    val savedRemaining = prefs.getLong(KEY_REMAINING_WHEN_PAUSED, remainingWhenPausedMillis)
                    if (savedRemaining > 0L) {
                        endTimeMillis = System.currentTimeMillis() + savedRemaining
                        prefs.edit()
                            .putBoolean(KEY_PAUSED, false)
                            .putLong(KEY_END_TIME, endTimeMillis)
                            .putLong(KEY_REMAINING_WHEN_PAUSED, 0L)
                            .apply()

                        startCompatForeground(buildNotification(savedRemaining, false))
                        startTimer(savedRemaining)
                    }
                }

                ACTION_STOP -> {
                    stopSession(prefs, completed = false)
                }

                else -> {
                    // Restored by OS (START_STICKY) after app swipe or reboot
                    val savedActive = prefs.getBoolean(KEY_SESSION_ACTIVE, false)
                    val savedPaused = prefs.getBoolean(KEY_PAUSED, false)
                    sessionId = prefs.getLong(KEY_SESSION_ID, 0L)
                    totalDurationMillis = prefs.getLong(KEY_TOTAL_DURATION, 0L)
                    isStrictMode = prefs.getBoolean(KEY_IS_STRICT, false)
                    allowPause = prefs.getBoolean(KEY_ALLOW_PAUSE, !isStrictMode)

                    if (savedActive && savedPaused) {
                        remainingWhenPausedMillis = prefs.getLong(KEY_REMAINING_WHEN_PAUSED, 0L)
                        if (remainingWhenPausedMillis > 0L) {
                            startCompatForeground(buildNotification(remainingWhenPausedMillis, true))
                        } else {
                            stopSession(prefs, completed = false)
                        }
                    } else {
                        val savedEnd = prefs.getLong(KEY_END_TIME, 0L)
                        val remaining = savedEnd - System.currentTimeMillis()
                        if (savedActive && remaining > 0L) {
                            endTimeMillis = savedEnd
                            startCompatForeground(buildNotification(remaining, false))
                            startTimer(remaining)
                        } else {
                            stopSession(prefs, completed = false)
                        }
                    }
                }
            }
        } catch (t: Throwable) {
            Log.e(TAG, "onStartCommand error", t)
        }

        return START_STICKY
    }

    private fun startTimer(durationMillis: Long) {
        countDownTimer?.cancel()
        countDownTimer = object : CountDownTimer(durationMillis, 1000L) {
            override fun onTick(millisUntilFinished: Long) {
                updateNotificationSafe(buildNotification(millisUntilFinished, false))
            }

            override fun onFinish() {
                try {
                    val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                    stopSession(prefs, completed = true)
                } catch (t: Throwable) {
                    Log.e(TAG, "onFinish error", t)
                }
            }
        }.start()
    }

    private fun stopSession(prefs: android.content.SharedPreferences, completed: Boolean) {
        countDownTimer?.cancel()
        val editor = prefs.edit()
            .putBoolean(KEY_SESSION_ACTIVE, false)
            .putBoolean(KEY_PAUSED, false)
            .putLong(KEY_END_TIME, 0L)
            .putLong(KEY_REMAINING_WHEN_PAUSED, 0L)

        if (completed && sessionId != 0L) {
            editor.putLong(KEY_LAST_COMPLETED_SESSION_ID, sessionId)
        }
        editor.commit()

        sendBroadcast(
            Intent(BlockingAccessibilityService.ACTION_CHECK_FOREGROUND).setPackage(packageName)
        )

        try {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } catch (_: Throwable) {
        }
        stopSelf()
    }

    private fun startCompatForeground(notification: Notification) {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
                // Android 14+ (API 34+): SPECIAL_USE only
                startForeground(
                    NOTIFICATION_ID,
                    notification,
                    ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE
                )
            } else {
                startForeground(NOTIFICATION_ID, notification)
            }
        } catch (t: Throwable) {
            Log.e(TAG, "startCompatForeground failed", t)
        }
    }

    private fun updateNotificationSafe(notification: Notification) {
        try {
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            manager.notify(NOTIFICATION_ID, notification)
        } catch (_: Throwable) {
        }
    }

    private fun buildNotification(remainingMillis: Long, isPaused: Boolean): Notification {
        val totalSeconds = remainingMillis / 1000
        val hours = totalSeconds / 3600
        val minutes = (totalSeconds % 3600) / 60
        val seconds = totalSeconds % 60
        val timeText = if (isPaused) {
            if (hours > 0) {
                String.format("%02d:%02d:%02d (Paused)", hours, minutes, seconds)
            } else {
                String.format("%02d:%02d (Paused)", minutes, seconds)
            }
        } else {
            if (hours > 0) {
                String.format("%02d:%02d:%02d remaining", hours, minutes, seconds)
            } else {
                String.format("%02d:%02d remaining", minutes, seconds)
            }
        }

        val launchIntent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP
        }
        val pendingIntent = PendingIntent.getActivity(
            this, 0, launchIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("Focus Mode On")
            .setContentText(timeText)
            .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setContentIntent(pendingIntent)
            .build()
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                CHANNEL_ID,
                "Active Focus Sessions",
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Shows active focus session timer and controls"
                setShowBadge(false)
                lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            }
            val manager = getSystemService(NotificationManager::class.java)
            manager.createNotificationChannel(channel)
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onTimeout(startId: Int, fgsType: Int) {
        try {
            val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            stopSession(prefs, completed = false)
        } catch (t: Throwable) {
            Log.e(TAG, "onTimeout error", t)
            stopSelf()
        }
   }

    override fun onDestroy() {
        countDownTimer?.cancel()
        super.onDestroy()
    }
}