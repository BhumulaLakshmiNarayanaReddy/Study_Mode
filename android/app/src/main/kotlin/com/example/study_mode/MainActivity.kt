package com.example.study_mode

import android.app.AlarmManager
import android.app.PendingIntent
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.drawable.Drawable
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.util.Base64
import android.util.Log
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import io.flutter.plugin.common.MethodCall
import com.example.study_mode.blocking.BlockingAccessibilityService
import com.example.study_mode.receiver.ScheduleReceiver
import com.example.study_mode.service.FocusForegroundService
import java.io.ByteArrayOutputStream
import java.util.Calendar
import kotlin.math.max
import org.json.JSONArray

class MainActivity : FlutterActivity() {
    private val CHANNEL = "study_mode/native"
    private val TAG = "MainActivity"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            handleMethodCall(call, result)
        }
    }

    private fun handleMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getLaunchableApps" -> getLaunchableApps(result)
            "getAppIcon" -> getAppIcon(call, result)
            "hasUsageAccess" -> hasUsageAccess(result)
            "requestUsageAccess" -> requestUsageAccess(result)
            "hasAccessibilityService" -> hasAccessibilityService(result)
            "requestAccessibilityService" -> requestAccessibilityService(result)
            "hasNotificationPermission" -> hasNotificationPermission(result)
            "requestNotificationPermission" -> requestNotificationPermission(result)
            "hasOverlayPermission" -> hasOverlayPermission(result)
            "requestOverlayPermission" -> requestOverlayPermission(result)
            "hasBatteryOptimizationExemption" -> hasBatteryOptimizationExemption(result)
            "requestBatteryOptimizationExemption" -> requestBatteryOptimizationExemption(result)
            "startFocusSession" -> startFocusSession(call, result)
            "pauseFocusSession" -> pauseFocusSession(result)
            "resumeFocusSession" -> resumeFocusSession(result)
            "stopFocusSession" -> stopFocusSession(result)
            "getRemainingTime" -> getRemainingTime(result)
            "isSessionActive" -> isSessionActive(result)
            "getSessionState" -> getSessionState(result)
            "updateBlockedPackages" -> updateBlockedPackages(call, result)
            "getInstallerPackageName" -> getInstallerPackageName(call, result)
            "getTodayScreenTime" -> getTodayScreenTime(result)
            "getScreenTimeForDay" -> getScreenTimeForDay(call, result)
            "armScheduleAlarm" -> armScheduleAlarm(call, result)
            "cancelScheduleAlarm" -> cancelScheduleAlarm(call, result)
            "canScheduleExactAlarms" -> canScheduleExactAlarms(result)
            "requestExactAlarmPermission" -> requestExactAlarmPermission(result)
            "postLocalNotification" -> postLocalNotification(call, result)
            "persistScheduleSnapshot" -> persistScheduleSnapshot(call, result)
            else -> result.notImplemented()
        }
    }

    private fun persistScheduleSnapshot(call: MethodCall, result: Result) {
        val snapshotJson = call.argument<String>("snapshotJson") ?: "[]"
        val prefsName = call.argument<String>("prefsName") ?: "study_mode_schedules"
        val key = call.argument<String>("key") ?: "enabled_schedules"
        getSharedPreferences(prefsName, MODE_PRIVATE)
            .edit()
            .putString(key, snapshotJson)
            .apply()
        Log.d(TAG, "Schedule snapshot persisted (${snapshotJson.length} chars)")
        result.success(true)
    }

    // ============ Recurring schedule alarms ============

    private fun canScheduleExactAlarms(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val am = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            result.success(am.canScheduleExactAlarms())
        } else {
            result.success(true)
        }
    }

    private fun requestExactAlarmPermission(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val am = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            if (!am.canScheduleExactAlarms()) {
                val intent = Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM).apply {
                    data = android.net.Uri.parse("package:$packageName")
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(intent)
            }
        }
        result.success(true)
    }

    /**
     * Arms one exact alarm for the NEXT occurrence of this weekly schedule.
     * Called by Flutter whenever schedules change (add/edit/toggle/delete) and
     * after boot restoration; recurring re-arming also happens on app open.
     */
    private fun armScheduleAlarm(call: MethodCall, result: Result) {
        val scheduleId = call.argument<Number>("scheduleId")?.toLong() ?: -1L
        val name = call.argument<String>("name") ?: "Focus Schedule"
        val startHour = call.argument<Number>("startHour")?.toInt() ?: 9
        val startMinute = call.argument<Number>("startMinute")?.toInt() ?: 0
        val durationMs = call.argument<Number>("durationMs")?.toLong() ?: (25 * 60 * 1000L)
        val isStrict = call.argument<Boolean>("isStrict") ?: false
        val allowPause = call.argument<Boolean>("allowPause") ?: true
        val blockedPackages = call.argument<List<String>>("blockedPackages") ?: emptyList()
        val daysOfWeek = call.argument<List<Int>>("daysOfWeek") ?: emptyList()

        if (scheduleId == -1L || daysOfWeek.isEmpty()) {
            result.error("INVALID_ARGUMENT", "scheduleId and daysOfWeek are required", null)
            return
        }

        val nextTriggerMillis = computeNextTriggerMillis(daysOfWeek.map { it }, startHour, startMinute)
        if (nextTriggerMillis == null) {
            result.error("NO_OCCURRENCE", "Schedule has no valid days of week", null)
            return
        }

        val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val pendingIntent = buildSchedulePendingIntent(
            scheduleId, name, durationMs, isStrict, allowPause, startHour, startMinute, blockedPackages, daysOfWeek
        )

        try {
            // Use setAlarmClock on Android 12+ to exempt from foreground service start restrictions
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val showIntent = Intent(this, MainActivity::class.java).apply {
                    flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK
                }
                val alarmClock = AlarmManager.AlarmClockInfo(nextTriggerMillis, PendingIntent.getActivity(
                    this, 0, showIntent, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                ))
                alarmManager.setAlarmClock(alarmClock, pendingIntent)
                Log.d(TAG, "Schedule $scheduleId armed with setAlarmClock for ${java.util.Date(nextTriggerMillis)}")
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                alarmManager.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
                Log.d(TAG, "Schedule $scheduleId armed with setExactAndAllowWhileIdle for ${java.util.Date(nextTriggerMillis)}")
            } else {
                alarmManager.setExact(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
                Log.d(TAG, "Schedule $scheduleId armed with setExact for ${java.util.Date(nextTriggerMillis)}")
            }
            val next = java.util.Date(nextTriggerMillis)
            result.success(mapOf("nextTriggerMillis" to nextTriggerMillis))
        } catch (e: SecurityException) {
            Log.e(TAG, "Exact alarm SecurityException for schedule $scheduleId", e)
            alarmManager.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, nextTriggerMillis, pendingIntent)
            result.success(mapOf("nextTriggerMillis" to nextTriggerMillis))
        }
    }

    private fun cancelScheduleAlarm(call: MethodCall, result: Result) {
        val scheduleId = call.argument<Number>("scheduleId")?.toLong() ?: -1L
        if (scheduleId == -1L) {
            result.error("INVALID_ARGUMENT", "scheduleId is required", null)
            return
        }
        val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
        // PendingIntents are matched by requestCode + intent; extras don't matter for matching,
        // so a bare PendingIntent with the same requestCode cancels the armed alarm.
        val pi = PendingIntent.getBroadcast(
            this,
            scheduleId.toInt(),
            Intent(this, ScheduleReceiver::class.java).apply {
                action = ScheduleReceiver.ACTION_SCHEDULE_TRIGGER
            },
            PendingIntent.FLAG_NO_CREATE or PendingIntent.FLAG_IMMUTABLE
        )
        if (pi != null) {
            alarmManager.cancel(pi)
            pi.cancel()
            Log.d(TAG, "Schedule $scheduleId alarm cancelled")
        }
        result.success(true)
    }

    private fun computeNextTriggerMillis(daysOfWeek: List<Int>, startHour: Int, startMinute: Int): Long? {
        if (daysOfWeek.isEmpty()) return null
        // Convert to Java Calendar convention: Sunday=1 ... Saturday=7 (matches our storage)
        val days = daysOfWeek.toSet()
        var best: Long? = null
        for (dayOffset in 0..7) {
            val candidate = Calendar.getInstance().apply {
                add(Calendar.DAY_OF_YEAR, dayOffset)
                set(Calendar.HOUR_OF_DAY, startHour)
                set(Calendar.MINUTE, startMinute)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
            }
            val matchesDay = days.contains(candidate.get(Calendar.DAY_OF_WEEK))
            val isFuture = candidate.timeInMillis > System.currentTimeMillis()
            if (matchesDay && isFuture) {
                val t = candidate.timeInMillis
                if (best == null || t < best) best = t
            }
        }
        return best
    }

    private fun buildSchedulePendingIntent(
        scheduleId: Long,
        name: String,
        durationMs: Long,
        isStrict: Boolean,
        allowPause: Boolean,
        startHour: Int,
        startMinute: Int,
        blockedPackages: List<String>,
        daysOfWeek: List<Int>
    ): PendingIntent {
        val intent = Intent(this, ScheduleReceiver::class.java).apply {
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
        return PendingIntent.getBroadcast(
            this,
            scheduleId.toInt(),
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    // ============ Local notifications from Dart ============

    private fun postLocalNotification(call: MethodCall, result: Result) {
        val title = call.argument<String>("title") ?: "Study Mode"
        val body = call.argument<String>("body") ?: ""
        val channelId = call.argument<String>("channelId") ?: "study_mode_alerts"
        val notificationId = call.argument<Number>("notificationId")?.toInt() ?: (System.currentTimeMillis() % 100000).toInt()

        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = android.app.NotificationChannel(
                channelId,
                if (channelId == "study_mode_alerts") "Study Mode Alerts" else "Study Mode",
                android.app.NotificationManager.IMPORTANCE_HIGH
            ).apply { description = "Study Mode alerts and reminders" }
            nm.createNotificationChannel(channel)
        }

        val contentIntent = PendingIntent.getActivity(
            this, notificationId,
            Intent(this, MainActivity::class.java).apply {
                addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP)
            },
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        val notification = androidx.core.app.NotificationCompat.Builder(this, channelId)
            .setContentTitle(title)
            .setContentText(body)
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setContentIntent(contentIntent)
            .setAutoCancel(true)
            .setPriority(androidx.core.app.NotificationCompat.PRIORITY_HIGH)
            .build()

        try {
            nm.notify(notificationId, notification)
            result.success(true)
        } catch (e: SecurityException) {
            result.error("NO_NOTIFICATION_PERMISSION", "POST_NOTIFICATIONS not granted", null)
        }
    }

    private fun getLaunchableApps(result: Result) {
        val packageManager = packageManager
        val intent = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        val activities = packageManager.queryIntentActivities(intent, PackageManager.GET_META_DATA)

        val apps = mutableListOf<Map<String, Any>>()
        val seenPackages = mutableSetOf<String>()

        for (resolveInfo in activities) {
            val appInfo = resolveInfo.activityInfo.applicationInfo
            val packageName = appInfo.packageName

            // Skip our own package
            if (packageName == this.packageName) continue

            // Deduplicate packages (some apps have multiple launcher activities)
            if (packageName in seenPackages) continue
            seenPackages.add(packageName)

            // Include all apps that have a launcher activity
            // Include updated system apps (like Chrome, Play Store) but exclude pure system apps
            val isSystemApp = (appInfo.flags and ApplicationInfo.FLAG_SYSTEM) != 0
            val isUpdatedSystemApp = (appInfo.flags and ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0

            // Skip pure system apps without launcher (but keep updated system apps like Chrome, YouTube, etc.)
            if (isSystemApp && !isUpdatedSystemApp) {
                // Additional check: if it has no launcher intent, skip
                val launchIntent = packageManager.getLaunchIntentForPackage(packageName)
                if (launchIntent == null) continue
            }

            val appName = packageManager.getApplicationLabel(appInfo).toString()

            // Get installer package name to identify user-installed vs pre-installed
// Get installer package name safely
            val installerPackageName = try {
                packageManager.getInstallerPackageName(packageName)
            } catch (_: Exception) {
                null
            }
            val isUserInstalled = installerPackageName != null && installerPackageName != "com.android.vending"
            apps.add(mapOf(
                "packageName" to packageName,
                "appName" to appName,
                "isSystemApp" to isSystemApp,
                "isUpdatedSystemApp" to isUpdatedSystemApp,
                "isUserInstalled" to isUserInstalled,
                "installerPackageName" to (installerPackageName ?: "")
            ))
        }

        // Sort by app name for better UX
        apps.sortBy { it["appName"] as String }

        result.success(apps)
    }

    private fun getAppIcon(call: MethodCall, result: Result) {
        val packageName = call.argument<String>("packageName")
        if (packageName.isNullOrEmpty()) {
            result.error("INVALID_ARGUMENT", "Package name required", null)
            return
        }

        try {
            val packageManager = packageManager
            val appInfo = packageManager.getApplicationInfo(packageName, 0)
            val drawable: Drawable = packageManager.getApplicationIcon(appInfo)

            // Convert drawable to bitmap
            val bitmap = if (drawable is android.graphics.drawable.BitmapDrawable) {
                drawable.bitmap
            } else {
                val bitmap = Bitmap.createBitmap(
                    drawable.intrinsicWidth,
                    drawable.intrinsicHeight,
                    Bitmap.Config.ARGB_8888
                )
                val canvas = android.graphics.Canvas(bitmap)
                drawable.setBounds(0, 0, canvas.width, canvas.height)
                drawable.draw(canvas)
                bitmap
            }

            // Convert to base64
            val stream = ByteArrayOutputStream()
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)
            val base64 = Base64.encodeToString(stream.toByteArray(), Base64.NO_WRAP)

            result.success(base64)
        } catch (e: Exception) {
            Log.e(TAG, "Error getting app icon for $packageName", e)
            result.error("ICON_ERROR", e.message, null)
        }
    }

    private fun isUsageAccessGranted(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.LOLLIPOP_MR1) return false
        val appOps = getSystemService(Context.APP_OPS_SERVICE) as android.app.AppOpsManager
        val mode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            appOps.unsafeCheckOpNoThrow(
                android.app.AppOpsManager.OPSTR_GET_USAGE_STATS,
                android.os.Process.myUid(),
                packageName
            )
        } else {
            @Suppress("DEPRECATION")
            appOps.checkOpNoThrow(
                android.app.AppOpsManager.OPSTR_GET_USAGE_STATS,
                android.os.Process.myUid(),
                packageName
            )
        }
        return if (mode == android.app.AppOpsManager.MODE_DEFAULT) {
            checkCallingOrSelfPermission(android.Manifest.permission.PACKAGE_USAGE_STATS) == PackageManager.PERMISSION_GRANTED
        } else {
            mode == android.app.AppOpsManager.MODE_ALLOWED
        }
    }

    private fun hasUsageAccess(result: Result) {
        result.success(isUsageAccessGranted())
    }

    private fun requestUsageAccess(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP_MR1) {
            try {
                val intent = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS).apply {
                    data = android.net.Uri.parse("package:$packageName")
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(intent)
            } catch (e: Exception) {
                val fallback = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(fallback)
            }
        }
        result.success(true)
    }

    private fun hasAccessibilityService(result: Result) {
        val serviceClassName = BlockingAccessibilityService::class.java.name
        val shortName = "$packageName/.blocking.BlockingAccessibilityService"
        val fullComponentName = "$packageName/$serviceClassName"

        val am = getSystemService(Context.ACCESSIBILITY_SERVICE) as android.view.accessibility.AccessibilityManager
        val enabledList = am.getEnabledAccessibilityServiceList(
            android.accessibilityservice.AccessibilityServiceInfo.FEEDBACK_ALL_MASK
        )

        // Check if our service is in the enabled list
        var isEnabled = enabledList.any { service ->
            val id = service.id ?: ""
            val name = service.resolveInfo?.serviceInfo?.name ?: ""
            id == fullComponentName || id == shortName || id.contains(serviceClassName) ||
            name == serviceClassName
        }

        // Also check Settings.Secure as backup (more reliable on some OEMs)
        val enabledServices = Settings.Secure.getString(
            contentResolver,
            Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES
        ) ?: ""
        val toggleEnabled = enabledServices.contains(fullComponentName) || enabledServices.contains(shortName) || enabledServices.contains(serviceClassName)

        // Use the most reliable check - Settings.Secure is authoritative
        isEnabled = isEnabled || toggleEnabled

        // Live check: if the toggle is enabled but the service process is not actually
        // Use the authoritative system check: if Android/Settings reports the service is enabled,
        // treat it as running so we don't falsely show "turned off" when the UI process restarts.
        val serviceRunning = BlockingAccessibilityService.isServiceRunning
        val toggleEnabledButNotRunning = isEnabled && !serviceRunning

        val packageManager = packageManager
        val componentName = android.content.ComponentName(this, BlockingAccessibilityService::class.java)
        val serviceInfo = try {
            packageManager.getServiceInfo(componentName, PackageManager.GET_META_DATA)
        } catch (e: Exception) {
            null
        }
        val serviceExists = serviceInfo != null && serviceInfo.enabled

        result.success(mapOf(
            "enabled" to isEnabled,
            "isServiceRunning" to serviceRunning,
            "serviceExists" to serviceExists,
            "toggleEnabledButNotRunning" to toggleEnabledButNotRunning
        ))
    }

    private fun requestAccessibilityService(result: Result) {
        val intent = Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        startActivity(intent)
        result.success(true)
    }

    private fun hasNotificationPermission(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = checkSelfPermission(android.Manifest.permission.POST_NOTIFICATIONS) ==
                PackageManager.PERMISSION_GRANTED
            result.success(granted)
        } else {
            result.success(true) // Granted by default on older versions
        }
    }

    private fun requestNotificationPermission(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            requestPermissions(arrayOf(android.Manifest.permission.POST_NOTIFICATIONS), 1001)
        }
        result.success(true)
    }

    private fun hasOverlayPermission(result: Result) {
        result.success(android.provider.Settings.canDrawOverlays(this))
    }

    private fun requestOverlayPermission(result: Result) {
        if (!android.provider.Settings.canDrawOverlays(this)) {
            val intent = Intent(
                android.provider.Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                android.net.Uri.parse("package:$packageName")
            )
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(intent)
        }
        result.success(true)
    }

    private fun hasBatteryOptimizationExemption(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val pm = getSystemService(Context.POWER_SERVICE) as android.os.PowerManager
            result.success(pm.isIgnoringBatteryOptimizations(packageName))
        } else {
            result.success(true)
        }
    }

    private fun requestBatteryOptimizationExemption(result: Result) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val pm = getSystemService(Context.POWER_SERVICE) as android.os.PowerManager
            if (!pm.isIgnoringBatteryOptimizations(packageName)) {
                try {
                    val intent = Intent(
                        Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                        android.net.Uri.parse("package:$packageName")
                    ).apply {
                        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    }
                    startActivity(intent)
                } catch (_: Exception) {
                    val fallback = Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS).apply {
                        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                    }
                    startActivity(fallback)
                }
            }
        }
        result.success(true)
    }

    private fun startFocusSession(call: MethodCall, result: Result) {
        val duration = call.argument<Number>("duration")?.toLong() ?: (25 * 60 * 1000L)
        val sessionId = call.argument<Number>("sessionId")?.toLong() ?: System.currentTimeMillis()
        val blockedPackages = call.argument<List<String>>("blockedPackages") ?: emptyList()
        val isStrict = call.argument<Boolean>("isStrict") ?: false
        val allowPause = if (isStrict) false else (call.argument<Boolean>("allowPause") ?: true)
        val endTimeMillis = System.currentTimeMillis() + duration

        // Immediately sync blocking state so BlockingAccessibilityService blocks apps right away
        val json = if (blockedPackages.isEmpty()) "[]" else JSONArray(blockedPackages).toString()
        getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE).edit().apply {
            putBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, true)
            putBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false)
            putLong(BlockingAccessibilityService.KEY_SESSION_ID, sessionId)
            putBoolean(BlockingAccessibilityService.KEY_IS_STRICT, isStrict)
            putLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, endTimeMillis)
            putString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, json)
            commit()
        }

        val intent = Intent(this, FocusForegroundService::class.java).apply {
            action = FocusForegroundService.ACTION_START
            putExtra(FocusForegroundService.EXTRA_DURATION, duration)
            putExtra(FocusForegroundService.EXTRA_SESSION_ID, sessionId)
            putStringArrayListExtra(FocusForegroundService.EXTRA_BLOCKED_PACKAGES, ArrayList(blockedPackages))
            putExtra(FocusForegroundService.EXTRA_IS_STRICT, isStrict)
            putExtra(FocusForegroundService.EXTRA_ALLOW_PAUSE, allowPause)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            ContextCompat.startForegroundService(this, intent)
        } else {
            startService(intent)
        }

        sendBroadcast(
            Intent(BlockingAccessibilityService.ACTION_CHECK_FOREGROUND).setPackage(packageName)
        )
        BlockingAccessibilityService.checkForegroundAppNow()

        result.success(true)
    }

    private fun pauseFocusSession(result: Result) {
        val blockingPrefs = getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)
        if (blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_IS_STRICT, false) &&
            blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)) {
            result.error("STRICT_MODE_ACTIVE", "Cannot pause during Strict Mode", null)
            return
        }
        blockingPrefs.edit().putBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, true).commit()

        val intent = Intent(this, FocusForegroundService::class.java).apply {
            action = FocusForegroundService.ACTION_PAUSE
        }
        startService(intent)
        result.success(true)
    }

    private fun resumeFocusSession(result: Result) {
        getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)
            .edit().putBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false).commit()

        val intent = Intent(this, FocusForegroundService::class.java).apply {
            action = FocusForegroundService.ACTION_RESUME
        }
        startService(intent)
        result.success(true)
    }

    private fun stopFocusSession(result: Result) {
        val blockingPrefs = getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)
        if (blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_IS_STRICT, false) &&
            blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)) {
            result.error("STRICT_MODE_ACTIVE", "Cannot stop session during Strict Mode", null)
            return
        }
        blockingPrefs.edit().apply {
            putBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)
            putBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false)
            putLong(BlockingAccessibilityService.KEY_SESSION_ID, -1L)
            putLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, 0L)
            commit()
        }

        val intent = Intent(this, FocusForegroundService::class.java).apply {
            action = FocusForegroundService.ACTION_STOP
        }
        startService(intent)
        result.success(true)
    }


    private fun getRemainingTime(result: Result) {
        val prefs = getSharedPreferences(FocusForegroundService.PREFS_NAME, MODE_PRIVATE)
        val isActive = prefs.getBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, false)
        val endWallTime = prefs.getLong(FocusForegroundService.KEY_END_TIME, 0L)
        val isPaused = prefs.getBoolean(FocusForegroundService.KEY_PAUSED, false)
        val remainingWhenPaused = prefs.getLong(FocusForegroundService.KEY_REMAINING_WHEN_PAUSED, 0L)

        val remaining = if (!isActive) {
            0L
        } else if (isPaused) {
            remainingWhenPaused
        } else {
            max(0L, endWallTime - System.currentTimeMillis())
        }

        result.success(remaining)
    }

    private fun isSessionActive(result: Result) {
        // Check both timer service and blocking service for active session
        val timerPrefs = getSharedPreferences(FocusForegroundService.PREFS_NAME, MODE_PRIVATE)
        val isActive = timerPrefs.getBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, false)
        val isPaused = timerPrefs.getBoolean(FocusForegroundService.KEY_PAUSED, false)
        val endWallTime = timerPrefs.getLong(FocusForegroundService.KEY_END_TIME, 0L)

        val blockingPrefs = getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)
        val blockingActive = blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)
        val blockingPaused = blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false)
        val blockingEndTime = blockingPrefs.getLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, 0L)

        // Session is active if either service reports active
        val timerActive = isActive && (isPaused || System.currentTimeMillis() < endWallTime)
        val blockingIsActive = blockingActive && (blockingPaused || System.currentTimeMillis() < blockingEndTime)
        val active = timerActive || blockingIsActive
        result.success(active)
    }

    private fun getSessionState(result: Result) {
        // Read from both services and merge state
        val timerPrefs = getSharedPreferences(FocusForegroundService.PREFS_NAME, MODE_PRIVATE)
        val blockingPrefs = getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)

        // Timer service state
        val timerActive = timerPrefs.getBoolean(FocusForegroundService.KEY_SESSION_ACTIVE, false)
        val timerPaused = timerPrefs.getBoolean(FocusForegroundService.KEY_PAUSED, false)
        val sessionId = timerPrefs.getLong(FocusForegroundService.KEY_SESSION_ID, -1L)
        val endWallTime = timerPrefs.getLong(FocusForegroundService.KEY_END_TIME, 0L)
        val totalDurationMs = timerPrefs.getLong(FocusForegroundService.KEY_TOTAL_DURATION, 25 * 60 * 1000L)
        val remainingWhenPaused = timerPrefs.getLong(FocusForegroundService.KEY_REMAINING_WHEN_PAUSED, 0L)
        val isStrict = timerPrefs.getBoolean(FocusForegroundService.KEY_IS_STRICT, false)
        val allowPause = timerPrefs.getBoolean(FocusForegroundService.KEY_ALLOW_PAUSE, true)
        val lastCompletedId = timerPrefs.getLong(FocusForegroundService.KEY_LAST_COMPLETED_SESSION_ID, -1L)

        // Blocking service state (as fallback)
        val blockingActive = blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)
        val blockingPaused = blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_IS_PAUSED, false)
        val blockingEndTime = blockingPrefs.getLong(BlockingAccessibilityService.KEY_SESSION_END_TIME, 0L)

        // Use timer service as primary, blocking service as fallback
        val isActive = if (timerActive) timerActive else blockingActive
        val isPaused = if (timerActive) timerPaused else blockingPaused
        val endTime = if (timerActive) endWallTime else blockingEndTime

        val remaining = if (!isActive) {
            0L
        } else if (isPaused) {
            remainingWhenPaused
        } else {
            max(0L, endTime - System.currentTimeMillis())
        }

        val stillActive = isActive && (isPaused || remaining > 0L)
        val blockedJson = blockingPrefs.getString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, "[]") ?: "[]"
        val blockedPackages = if (blockedJson == "[]") {
            emptyList()
        } else {
            blockedJson.removeSurrounding("[").removeSurrounding("]").replace("\"", "").split(",").filter { it.isNotEmpty() }
        }

        result.success(mapOf(
            "isActive" to stillActive,
            "sessionId" to sessionId,
            "remainingMs" to remaining,
            "totalDurationMs" to totalDurationMs,
            "isPaused" to isPaused,
            "isStrict" to isStrict,
            "allowPause" to allowPause,
            "blockedPackages" to blockedPackages,
            "lastCompletedSessionId" to lastCompletedId
        ))
    }

    private fun updateBlockedPackages(call: MethodCall, result: Result) {
        val blockingPrefs = getSharedPreferences(BlockingAccessibilityService.PREFS_NAME, MODE_PRIVATE)
        if (blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_IS_STRICT, false) &&
            blockingPrefs.getBoolean(BlockingAccessibilityService.KEY_ACTIVE_SESSION, false)) {
            result.error("STRICT_MODE_ACTIVE", "Cannot modify blocked apps during Strict Mode", null)
            return
        }

        val packages = call.argument<List<String>>("packages") ?: emptyList()
        val prefs = blockingPrefs.edit()
        val json = if (packages.isEmpty()) "[]" else JSONArray(packages).toString()
        prefs.putString(BlockingAccessibilityService.KEY_BLOCKED_PACKAGES, json)
        prefs.commit()

        sendBroadcast(
            Intent(BlockingAccessibilityService.ACTION_CHECK_FOREGROUND).setPackage(packageName)
        )
        BlockingAccessibilityService.checkForegroundAppNow()

        result.success(true)
    }

    private fun getInstallerPackageName(call: MethodCall, result: Result) {
        val packageName = call.argument<String>("packageName")
        if (packageName.isNullOrEmpty()) {
            result.error("INVALID_ARGUMENT", "Package name required", null)
            return
        }

        val installer = packageManager.getInstallerPackageName(packageName)
        result.success(installer)
    }

    private fun getTodayScreenTime(result: Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.LOLLIPOP_MR1) {
            result.error("UNSUPPORTED", "UsageStatsManager requires API 22+", null)
            return
        }

        if (!isUsageAccessGranted()) {
            result.error("PERMISSION_DENIED", "Usage access not granted", null)
            return
        }

        val calendar = java.util.Calendar.getInstance().apply {
            set(java.util.Calendar.HOUR_OF_DAY, 0)
            set(java.util.Calendar.MINUTE, 0)
            set(java.util.Calendar.SECOND, 0)
            set(java.util.Calendar.MILLISECOND, 0)
        }
        val startOfDayMillis = calendar.timeInMillis
        val nowMillis = System.currentTimeMillis()

        try {
            result.success(queryScreenTimeForRange(startOfDayMillis, nowMillis))
        } catch (e: Exception) {
            Log.e(TAG, "Error getting today screen time", e)
            result.error("USAGE_STATS_ERROR", e.message, null)
        }
    }

    private fun getScreenTimeForDay(call: MethodCall, result: Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.LOLLIPOP_MR1) {
            result.error("UNSUPPORTED", "UsageStatsManager requires API 22+", null)
            return
        }

        if (!isUsageAccessGranted()) {
            result.error("PERMISSION_DENIED", "Usage access not granted", null)
            return
        }

        val startMs = call.argument<Number>("startMs")?.toLong()
        val endMs = call.argument<Number>("endMs")?.toLong()
        if (startMs == null || endMs == null) {
            result.error("INVALID_ARGUMENT", "startMs and endMs are required", null)
            return
        }

        try {
            result.success(queryScreenTimeForRange(startMs, endMs))
        } catch (e: Exception) {
            Log.e(TAG, "Error getting screen time for range", e)
            result.error("USAGE_STATS_ERROR", e.message, null)
        }
    }

    private fun queryScreenTimeForRange(startMillis: Long, endMillis: Long): Map<String, Any> {
        val usageStatsManager = getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
        val events = usageStatsManager.queryEvents(startMillis, endMillis)

        val foregroundTimeMap = mutableMapOf<String, Long>()
        val activeStartTimes = mutableMapOf<String, Long>()
        val launchCountMap = mutableMapOf<String, Int>()
        val lastUsedMap = mutableMapOf<String, Long>()

        val event = UsageEvents.Event()
        while (events.getNextEvent(event)) {
            val pkg = event.packageName ?: continue
            if (pkg == this.packageName) continue

            when (event.eventType) {
                UsageEvents.Event.MOVE_TO_FOREGROUND -> {
                    if (!activeStartTimes.containsKey(pkg)) {
                        activeStartTimes[pkg] = event.timeStamp
                        launchCountMap[pkg] = (launchCountMap[pkg] ?: 0) + 1
                    }
                    lastUsedMap[pkg] = max(lastUsedMap[pkg] ?: 0L, event.timeStamp)
                }
                UsageEvents.Event.MOVE_TO_BACKGROUND,
                23 -> { // UsageEvents.Event.ACTIVITY_STOPPED (API 29+)
                    val startTime = activeStartTimes.remove(pkg)
                    if (startTime != null) {
                        val duration = event.timeStamp - startTime
                        if (duration > 0) {
                            foregroundTimeMap[pkg] = (foregroundTimeMap[pkg] ?: 0L) + duration
                        }
                    }
                    lastUsedMap[pkg] = max(lastUsedMap[pkg] ?: 0L, event.timeStamp)
                }
            }
        }

        // Close any sessions still in foreground at endMillis (only if endMillis is near now)
        val clampedEnd = minOf(endMillis, System.currentTimeMillis())
        for ((pkg, startTime) in activeStartTimes) {
            val duration = clampedEnd - startTime
            if (duration > 0) {
                foregroundTimeMap[pkg] = (foregroundTimeMap[pkg] ?: 0L) + duration
            }
        }

        // Fallback to queryUsageStats if queryEvents yielded nothing
        if (foregroundTimeMap.isEmpty()) {
            val statsList = usageStatsManager.queryUsageStats(
                UsageStatsManager.INTERVAL_DAILY,
                startMillis,
                endMillis
            ) ?: emptyList()
            for (stats in statsList) {
                val pkg = stats.packageName ?: continue
                if (pkg == this.packageName) continue
                if (stats.totalTimeInForeground > 0 && stats.lastTimeUsed >= startMillis) {
                    foregroundTimeMap[pkg] = (foregroundTimeMap[pkg] ?: 0L) + stats.totalTimeInForeground
                    lastUsedMap[pkg] = max(lastUsedMap[pkg] ?: 0L, stats.lastTimeUsed)
                }
            }
        }

        val pm = packageManager
        val apps = mutableListOf<Map<String, Any>>()
        var totalScreenTimeMs = 0L
        var totalLaunches = 0

        for ((pkg, timeMs) in foregroundTimeMap) {
            if (timeMs <= 0) continue
            if (pkg == this.packageName) continue

            try {
                val appInfo = pm.getApplicationInfo(pkg, 0)
                val appName = pm.getApplicationLabel(appInfo).toString()
                val isSystemApp = (appInfo.flags and ApplicationInfo.FLAG_SYSTEM) != 0
                val isUpdatedSystemApp = (appInfo.flags and ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0
                // Skip non-updated pure system background components without a launcher icon
                if (isSystemApp && !isUpdatedSystemApp && pm.getLaunchIntentForPackage(pkg) == null) {
                    continue
                }

                val launches = launchCountMap[pkg] ?: 0
                totalScreenTimeMs += timeMs
                totalLaunches += launches

                apps.add(mapOf(
                    "packageName" to pkg,
                    "appName" to appName,
                    "totalTimeMs" to timeMs,
                    "launchCount" to launches,
                    "lastTimeUsed" to (lastUsedMap[pkg] ?: endMillis),
                    "isSystemApp" to isSystemApp
                ))
            } catch (e: Exception) {
                // App might be uninstalled, skip
            }
        }

        apps.sortByDescending { it["totalTimeMs"] as Long }

        return mapOf(
            "totalScreenTimeMs" to totalScreenTimeMs,
            "totalLaunches" to totalLaunches,
            "apps" to apps
        )
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        // Handle permission results if needed
    }
}