package com.example.study_mode.receiver

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log
import androidx.core.content.ContextCompat
import com.example.study_mode.service.FocusForegroundService

/**
 * Broadcast receiver for notification actions (pause, resume, stop).
 */
class NotificationReceiver : BroadcastReceiver() {

    companion object {
        private const val TAG = "NotificationReceiver"
    }

    override fun onReceive(context: Context, intent: Intent) {
        val receivedAction = intent.action
        Log.d(TAG, "Notification action: $receivedAction")

        when (receivedAction) {
            FocusForegroundService.ACTION_PAUSE,
            FocusForegroundService.ACTION_RESUME,
            FocusForegroundService.ACTION_STOP -> {
                val serviceIntent = Intent(context, FocusForegroundService::class.java).apply {
                    action = receivedAction
                }
                ContextCompat.startForegroundService(context, serviceIntent)
            }
        }
    }
}