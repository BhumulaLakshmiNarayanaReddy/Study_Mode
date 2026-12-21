package com.example.study_mode.receiver

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.os.Build
import android.util.Log
import androidx.core.content.ContextCompat
import com.example.study_mode.blocking.BlockingAccessibilityService
import com.example.study_mode.service.FocusForegroundService

/**
 * Broadcast receiver for device boot and package replacement.
 * Restores active focus sessions after reboot.
 */
class BootReceiver : BroadcastReceiver() {

    companion object {
        const val TAG = "BootReceiver"
    }

    override fun onReceive(context: Context, intent: Intent) {
        val action = intent.action
        Log.d(TAG, "Received broadcast: $action")

        when (action) {
            Intent.ACTION_BOOT_COMPLETED -> onBootCompleted(context)
            Intent.ACTION_MY_PACKAGE_REPLACED -> onPackageReplaced(context)
        }
    }


    private fun onBootCompleted(context: Context) {
        Log.d(TAG, "Boot completed - restoring sessions")

        // Restore blocking state
        restoreBlockingSession(context)

        // Restore timer state
        restoreTimerSession(context)

        // Re-arm enabled schedule alarms from persisted snapshot
        restoreScheduleAlarms(context)
    }

    private fun onPackageReplaced(context: Context) {
        Log.d(TAG, "Package replaced - restoring sessions")
        onBootCompleted(context)
    }


    private fun restoreBlockingSession(context: Context) {
        val prefs = context.getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, Context.MODE_PRIVATE)

        val wasActive = prefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)
        val sessionId = prefs.getLong(BlockingAccessibilityService.KEY_SESSION_ID, -1)
        val isStrict = prefs.getBoolean(BlockingAccessibilityService.KEY_IS_STRICT, false)
        val endTime = prefs.getLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, 0)

        if (wasActive && sessionId != -1L && System.currentTimeMillis() < endTime) {
            val remainingTime = endTime - System.currentTimeMillis()
            val blockedPackages = getBlockedPackages(prefs)

            if (blockedPackages.isNotEmpty()) {
                // Restart blocking - the service will be started by system when accessibility is enabled
                // We just need to ensure the state is preserved
                Log.d(TAG, "Blocking session restored: $sessionId, remaining: ${remainingTime}ms")
            } else {
                // No packages to block, clear state
                clearBlockingState(prefs)
            }
        } else if (wasActive) {
            // Session expired
            clearBlockingState(prefs)
        }
    }

    private fun restoreTimerSession(context: Context) {
        // Use the same prefs names as the services
        val timerPrefs = context.getSharedPreferences(FocusForegroundService.PREFS_NAME, Context.MODE_PRIVATE)
        val blockingPrefs = context.getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, Context.MODE_PRIVATE)

        val wasActive = timerPrefs.getBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, false)
        val sessionId = timerPrefs.getLong(FocusForegroundService.KEY_SESSION_ID, -1)
        val endWallTime = timerPrefs.getLong(FocusForegroundService.KEY_END_TIME, 0)
        val isStrict = timerPrefs.getBoolean(FocusForegroundService.KEY_IS_STRICT, false)
        val allowPause = timerPrefs.getBoolean(FocusForegroundService.KEY_ALLOW_PAUSE, true)
        val wasPaused = timerPrefs.getBoolean(FocusForegroundService.KEY_PAUSED, false)
        val remainingWhenPaused = timerPrefs.getLong(FocusForegroundService.KEY_REMAINING_WHEN_PAUSED, 0)

        if (!wasActive || sessionId == -1L) return

        val remainingTime = if (wasPaused) {
            remainingWhenPaused
        } else {
            endWallTime - System.currentTimeMillis()
        }

        if (remainingTime > 0) {
            val blockedPackages = ArrayList(getBlockedPackages(blockingPrefs))
            val intent = Intent(context, FocusForegroundService::class.java).apply {
                action = FocusForegroundService.ACTION_START
                putExtra(FocusForegroundService.EXTRA_DURATION, remainingTime)
                putExtra(FocusForegroundService.EXTRA_SESSION_ID, sessionId)
                putStringArrayListExtra(FocusForegroundService.EXTRA_BLOCKED_PACKAGES, blockedPackages)
                putExtra(FocusForegroundService.EXTRA_IS_STRICT, isStrict)
                putExtra(FocusForegroundService.EXTRA_ALLOW_PAUSE, allowPause)
            }
            ContextCompat.startForegroundService(context, intent)
            Log.d(TAG, "Timer session restored after boot: $sessionId, remaining=${remainingTime}ms, strict=$isStrict")
        } else {
            // Session expired while device was off — clean up both timer & blocking state
            clearTimerState(timerPrefs)
            clearBlockingState(blockingPrefs)
            Log.d(TAG, "Expired session $sessionId cleared after boot")
        }
    }

    private fun getBlockedPackages(prefs: SharedPreferences): List<String> {
        val json = prefs.getString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, "[]") ?: "[]"
        // Safe handling of nullable string with proper parsing
        if (json.isNullOrEmpty() || json == "[]") return emptyList()
        // Simple JSON parsing - remove brackets and quotes, split by comma
        return json
            .removeSurrounding("[")
            .removeSurrounding("]")
            .replace("\"", "")
            .split(",")
            .filter { it.isNotEmpty() }
    }

    private fun clearBlockingState(prefs: SharedPreferences) {
        prefs.edit().apply {
            putBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)
            putLong(BlockingAccessibilityService.KEY_SESSION_ID, -1L)
            putBoolean(BlockingAccessibilityService.KEY_IS_STRICT, false)
            putLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, 0)
        }.apply()
    }

    private fun clearTimerState(prefs: SharedPreferences) {
        prefs.edit().clear().apply()
    }

    // ============ Schedule alarm restoration after boot ============
    // MainActivity persists a JSON snapshot of all enabled schedules into
    // "study_mode_schedules" prefs whenever alarms are armed. After boot we
    // re-arm from that snapshot.
    private val SCHEDULE_PREFS_NAME = "study_mode_schedules"
    private val SCHEDULE_SNAPSHOT_KEY = "enabled_schedules"

    private fun restoreScheduleAlarms(context: Context) {
        val prefs = context.getSharedPreferences(SCHEDULE_PREFS_NAME, Context.MODE_PRIVATE)
        val snapshot = prefs.getString(SCHEDULE_SNAPSHOT_KEY, "[]") ?: "[]"

        val alarmManager = context.getSystemService(Context.ALARM_SERVICE) as android.app.AlarmManager
        val schedules = try {
            val arr = org.json.JSONArray(snapshot)
            (0 until arr.length()).map { arr.getJSONObject(it) }
        } catch (e: Exception) {
            Log.w(TAG, "Failed to parse schedule snapshot", e)
            emptyList()
        }

        var restored = 0
        for (s in schedules) {
            try {
                val scheduleId = s.getLong("scheduleId")
                val name = s.optString("name", "Focus Schedule")
                val startHour = s.optInt("startHour", 9)
                val startMinute = s.optInt("startMinute", 0)
                val durationMs = s.optLong("durationMs", 25 * 60 * 1000L)
                val isStrict = s.optBoolean("isStrict", false)
                val allowPause = s.optBoolean("allowPause", true)
                val daysJson = s.optJSONArray("daysOfWeek") ?: continue
                val days = (0 until daysJson.length()).map { daysJson.getInt(it) }
                if (days.isEmpty()) continue
                val blockedArr = s.optJSONArray("blockedPackages") ?: org.json.JSONArray()
                val blocked = (0 until blockedArr.length()).map { blockedArr.getString(it) }

                val nextMillis = computeNextTrigger(days, startHour, startMinute) ?: continue
                val pi = buildPendingIntent(context, scheduleId, name, durationMs, isStrict, allowPause, startHour, startMinute, blocked, days)

                if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                    val showIntent = Intent(context, com.example.study_mode.MainActivity::class.java).apply {
                        flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
                    }
                    val alarmClock = AlarmManager.AlarmClockInfo(nextMillis, PendingIntent.getActivity(
                        context, 0, showIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                    ))
                    alarmManager.setAlarmClock(alarmClock, pi)
                } else if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.M) {
                    alarmManager.setExactAndAllowWhileIdle(android.app.AlarmManager.RTC_WAKEUP, nextMillis, pi)
                } else {
                    alarmManager.setExact(android.app.AlarmManager.RTC_WAKEUP, nextMillis, pi)
                }
                restored++
                Log.d(TAG, "Schedule $scheduleId re-armed after boot for ${java.util.Date(nextMillis)}")
            } catch (e: Exception) {
                Log.w(TAG, "Failed to re-arm a schedule after boot", e)
            }
        }
        Log.d(TAG, "Restored $restored schedule alarms after boot")
    }

    private fun computeNextTrigger(daysOfWeek: List<Int>, startHour: Int, startMinute: Int): Long? {
        if (daysOfWeek.isEmpty()) return null
        var best: Long? = null
        for (dayOffset in 0..7) {
            val candidate = java.util.Calendar.getInstance().apply {
                add(java.util.Calendar.DAY_OF_YEAR, dayOffset)
                set(java.util.Calendar.HOUR_OF_DAY, startHour)
                set(java.util.Calendar.MINUTE, startMinute)
                set(java.util.Calendar.SECOND, 0)
                set(java.util.Calendar.MILLISECOND, 0)
            }
            if (daysOfWeek.contains(candidate.get(java.util.Calendar.DAY_OF_WEEK)) &&
                candidate.timeInMillis > System.currentTimeMillis()) {
                val t = candidate.timeInMillis
                if (best == null || t < best) best = t
            }
        }
        return best
    }

    private fun buildPendingIntent(
        context: Context,
        scheduleId: Long,
        name: String,
        durationMs: Long,
        isStrict: Boolean,
        allowPause: Boolean,
        startHour: Int,
        startMinute: Int,
        blockedPackages: List<String>,
        daysOfWeek: List<Int>
    ): android.app.PendingIntent {
        val intent = Intent(context, ScheduleReceiver::class.java).apply {
            action = ScheduleReceiver.ACTION_SCHEDULE_TRIGGER
            putExtra(ScheduleReceiver.EXTRA_SCHEDULE_ID, scheduleId)
            putExtra(ScheduleReceiver.EXTRA_SCHEDULE_NAME, name)
            putExtra(ScheduleReceiver.EXTRA_DURATION_MS, durationMs)
            putExtra(ScheduleReceiver.EXTRA_IS_STRICT, isStrict)
            putExtra(ScheduleReceiver.EXTRA_ALLOW_PAUSE, allowPause)
            putExtra(ScheduleReceiver.EXTRA_START_HOUR, startHour)
            putExtra(ScheduleReceiver.EXTRA_START_MINUTE, startMinute)
            putExtra(ScheduleReceiver.EXTRA_BLOCKED_PACKAGES, org.json.JSONArray(blockedPackages).toString())
            putExtra(ScheduleReceiver.EXTRA_DAYS_OF_WEEK, org.json.JSONArray(daysOfWeek).toString())
        }
        return android.app.PendingIntent.getBroadcast(
            context,
            scheduleId.toInt(),
            intent,
            android.app.PendingIntent.FLAG_UPDATE_CURRENT or android.app.PendingIntent.FLAG_IMMUTABLE
        )
    }
}