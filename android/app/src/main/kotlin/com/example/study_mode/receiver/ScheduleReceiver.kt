package com.example.study_mode.receiver

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import androidx.core.content.ContextCompat
import com.example.study_mode.blocking.BlockingAccessibilityService
import com.example.study_mode.service.FocusForegroundService
import org.json.JSONArray

/**
 * Fired by AlarmManager when a recurring focus schedule reaches its start time.
 * Starts FocusForegroundService with the schedule's settings (which in turn
 * activates BlockingAccessibilityService), then re-arms the next weekly occurrence.
 */
class ScheduleReceiver : BroadcastReceiver() {

    companion object {
        const val TAG = "ScheduleReceiver"

        const val ACTION_SCHEDULE_TRIGGER = "com.example.study_mode.SCHEDULE_TRIGGER"
        const val ACTION_REARM_SCHEDULE = "com.example.study_mode.REARM_SCHEDULE"

        const val EXTRA_SCHEDULE_ID = "schedule_id"
        const val EXTRA_SCHEDULE_NAME = "schedule_name"
        const val EXTRA_DURATION_MS = "duration_ms"
        const val EXTRA_IS_STRICT = "is_strict"
        const val EXTRA_ALLOW_PAUSE = "allow_pause"
        const val EXTRA_BLOCKED_PACKAGES = "blocked_packages" // JSON array string
        const val EXTRA_DAYS_OF_WEEK = "days_of_week" // JSON array string
        const val EXTRA_START_HOUR = "start_hour"
        const val EXTRA_START_MINUTE = "start_minute"
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != ACTION_SCHEDULE_TRIGGER) return

        val pm = context.getSystemService(Context.POWER_SERVICE) as android.os.PowerManager
        val wakeLock = pm.newWakeLock(android.os.PowerManager.PARTIAL_WAKE_LOCK, "StudyMode:ScheduleWakeLock")
        wakeLock.acquire(5000L)

        try {
            val scheduleId = intent.getLongExtra(EXTRA_SCHEDULE_ID, -1L)
            val scheduleName = intent.getStringExtra(EXTRA_SCHEDULE_NAME) ?: "Focus Schedule"
            val durationMs = intent.getLongExtra(EXTRA_DURATION_MS, 25 * 60 * 1000L)
            val isStrict = intent.getBooleanExtra(EXTRA_IS_STRICT, false)
            val allowPause = intent.getBooleanExtra(EXTRA_ALLOW_PAUSE, true)
            val startHour = intent.getIntExtra(EXTRA_START_HOUR, 9)
            val startMinute = intent.getIntExtra(EXTRA_START_MINUTE, 0)
            val blockedPackagesJson = intent.getStringExtra(EXTRA_BLOCKED_PACKAGES) ?: "[]"
            val daysJson = intent.getStringExtra(EXTRA_DAYS_OF_WEEK) ?: "[]"

            Log.d(TAG, "Schedule triggered: id=$scheduleId name=$scheduleName duration=${durationMs}ms strict=$isStrict")

            // Don't start a new session if one is already running
            val timerPrefs = context.getSharedPreferences(FocusForegroundService.PREFS_NAME, Context.MODE_PRIVATE)
            val sessionActive = timerPrefs.getBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, false)
            val endTime = timerPrefs.getLong(FocusForegroundService.KEY_END_TIME, 0L)
            val isPaused = timerPrefs.getBoolean(FocusForegroundService.KEY_PAUSED, false)
            val remaining = if (isPaused) {
                timerPrefs.getLong(FocusForegroundService.KEY_REMAINING_WHEN_PAUSED, 0L)
            } else {
                endTime - System.currentTimeMillis()
            }
            if (sessionActive && remaining > 0) {
                Log.d(TAG, "Session already active, skipping schedule trigger")
                // Still re-arm the next occurrence
                rearmNextOccurrence(context, scheduleId, scheduleName, durationMs, isStrict, allowPause, startHour, startMinute, blockedPackagesJson, daysJson)
                return
            }

            val blockedPackages = parseJsonArray(blockedPackagesJson)
            Log.d(TAG, "Schedule blockedPackagesJson=$blockedPackagesJson parsed=$blockedPackages")

            // IMMEDIATELY write session state to SharedPreferences synchronously (.commit())
            // so BlockingAccessibilityService sees active state right away
            val prefs = context.getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, Context.MODE_PRIVATE)
            val sessionId = System.currentTimeMillis()
            val endTimeMillis = System.currentTimeMillis() + durationMs
            val json = if (blockedPackages.isEmpty()) "[]" else JSONArray(blockedPackages).toString()
            prefs.edit().apply {
                putBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, true)
                putBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false)
                putLong(BlockingAccessibilityService.KEY_SESSION_ID, sessionId)
                putBoolean(BlockingAccessibilityService.KEY_IS_STRICT, isStrict)
                putLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, endTimeMillis)
                putString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, json)
                commit() // synchronous write
            }

            // Also update the timer service prefs
            timerPrefs.edit().apply {
                putBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, true)
                putBoolean(FocusForegroundService.KEY_PAUSED, false)
                putLong(FocusForegroundService.KEY_SESSION_ID, sessionId)
                putLong(FocusForegroundService.KEY_END_TIME, endTimeMillis)
                putLong(FocusForegroundService.KEY_TOTAL_DURATION, durationMs)
                putLong(FocusForegroundService.KEY_REMAINING_WHEN_PAUSED, 0L)
                putBoolean(FocusForegroundService.KEY_IS_STRICT, isStrict)
                putBoolean(FocusForegroundService.KEY_ALLOW_PAUSE, allowPause)
                putString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, json)
                commit()
            }

            val serviceIntent = Intent(context, FocusForegroundService::class.java).apply {
                action = FocusForegroundService.ACTION_START
                putExtra(FocusForegroundService.EXTRA_DURATION, durationMs)
                putExtra(FocusForegroundService.EXTRA_SESSION_ID, sessionId)
                putStringArrayListExtra(FocusForegroundService.EXTRA_BLOCKED_PACKAGES, ArrayList(blockedPackages))
                putExtra(FocusForegroundService.EXTRA_IS_STRICT, isStrict)
                putExtra(FocusForegroundService.EXTRA_ALLOW_PAUSE, allowPause)
            }
            ContextCompat.startForegroundService(context, serviceIntent)

            // Send broadcast to BlockingAccessibilityService to immediately check
            // and block any restricted app currently in the foreground
            val checkIntent = Intent(BlockingAccessibilityService.ACTION_CHECK_FOREGROUND).apply {
                setPackage(context.packageName)
            }
            context.sendBroadcast(checkIntent)

            // Also call direct static method for immediate check (works even if broadcast is delayed)
            // This triggers BlockingAccessibilityService to check and block current foreground app
            BlockingAccessibilityService.checkForegroundAppNow()

            // Re-arm the next weekly occurrence of this schedule immediately
            rearmNextOccurrence(context, scheduleId, scheduleName, durationMs, isStrict, allowPause, startHour, startMinute, blockedPackagesJson, daysJson)
        } finally {
            if (wakeLock.isHeld) {
                wakeLock.release()
            }
        }
    }

    private fun rearmNextOccurrence(
        context: Context,
        scheduleId: Long,
        scheduleName: String,
        durationMs: Long,
        isStrict: Boolean,
        allowPause: Boolean,
        startHour: Int,
        startMinute: Int,
        blockedPackagesJson: String,
        daysJson: String
    ) {
        val daysOfWeek = parseJsonArrayInt(daysJson)
        if (daysOfWeek.isEmpty()) return

        val nextTriggerMillis = computeNextTriggerMillis(daysOfWeek, startHour, startMinute)
        if (nextTriggerMillis == null) return

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as android.app.AlarmManager
        val pendingIntent = buildSchedulePendingIntent(
            context, scheduleId, scheduleName, durationMs, isStrict, allowPause, startHour, startMinute, blockedPackagesJson, daysJson
        )

        try {
            // Use setAlarmClock on Android 12+ to exempt from foreground service start restrictions
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val showIntent = Intent(context, com.example.study_mode.MainActivity::class.java).apply {
                    flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
                }
                val alarmClock = AlarmManager.AlarmClockInfo(nextTriggerMillis, PendingIntent.getActivity(
                    context, 0, showIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                ))
                alarmManager.setAlarmClock(alarmClock, pendingIntent)
                Log.d(TAG, "Re-armed schedule $scheduleId with setAlarmClock for ${java.util.Date(nextTriggerMillis)}")
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                alarmManager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
                Log.d(TAG, "Re-armed schedule $scheduleId with setExactAndAllowWhileIdle for ${java.util.Date(nextTriggerMillis)}")
            } else {
                alarmManager.setExact(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
                Log.d(TAG, "Re-armed schedule $scheduleId with setExact for ${java.util.Date(nextTriggerMillis)}")
            }
        } catch (e: SecurityException) {
            Log.e(TAG, "Exact alarm SecurityException for schedule $scheduleId", e)
            alarmManager.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
        }
    }

    private fun computeNextTriggerMillis(daysOfWeek: List<Int>, startHour: Int, startMinute: Int): Long? {
        if (daysOfWeek.isEmpty()) return null
        val days = daysOfWeek.toSet()
        var best: Long? = null
        for (dayOffset in 0..7) {
            val candidate = java.util.Calendar.getInstance().apply {
                add(java.util.Calendar.DAY_OF_YEAR, dayOffset)
                set(java.util.Calendar.HOUR_OF_DAY, startHour)
                set(java.util.Calendar.MINUTE, startMinute)
                set(java.util.Calendar.SECOND, 0)
                set(java.util.Calendar.MILLISECOND, 0)
            }
            val matchesDay = days.contains(candidate.get(java.util.Calendar.DAY_OF_WEEK))
            val isFuture = candidate.timeInMillis > System.currentTimeMillis()
            if (matchesDay && isFuture) {
                val t = candidate.timeInMillis
                if (best == null || t < best) best = t
            }
        }
        return best
    }

    private fun buildSchedulePendingIntent(
        context: Context,
        scheduleId: Long,
        name: String,
        durationMs: Long,
        isStrict: Boolean,
        allowPause: Boolean,
        startHour: Int,
        startMinute: Int,
        blockedPackagesJson: String,
        daysJson: String
    ): PendingIntent {
        val intent = Intent(context, ScheduleReceiver::class.java).apply {
            action = ScheduleReceiver.ACTION_SCHEDULE_TRIGGER
            putExtra(ScheduleReceiver.EXTRA_SCHEDULE_ID, scheduleId)
            putExtra(ScheduleReceiver.EXTRA_SCHEDULE_NAME, name)
            putExtra(ScheduleReceiver.EXTRA_DURATION_MS, durationMs)
            putExtra(ScheduleReceiver.EXTRA_IS_STRICT, isStrict)
            putExtra(ScheduleReceiver.EXTRA_ALLOW_PAUSE, allowPause)
            putExtra(ScheduleReceiver.EXTRA_START_HOUR, startHour)
            putExtra(ScheduleReceiver.EXTRA_START_MINUTE, startMinute)
            putExtra(ScheduleReceiver.EXTRA_BLOCKED_PACKAGES, blockedPackagesJson)
            putExtra(ScheduleReceiver.EXTRA_DAYS_OF_WEEK, daysJson)
        }
        return PendingIntent.getBroadcast(
            context,
            scheduleId.toInt(),
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    private fun parseJsonArray(json: String): List<String> {
        return try {
            val arr = JSONArray(json)
            (0 until arr.length()).map { arr.getString(it) }
        } catch (e: Exception) {
            emptyList()
        }
    }

    private fun parseJsonArrayInt(json: String): List<Int> {
        return try {
            val arr = JSONArray(json)
            (0 until arr.length()).map { arr.getInt(it) }
        } catch (e: Exception) {
            emptyList()
        }
    }
}