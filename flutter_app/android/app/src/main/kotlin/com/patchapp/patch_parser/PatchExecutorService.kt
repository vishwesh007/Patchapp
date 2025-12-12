package com.patchapp.patch_parser

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.os.Binder
import android.os.Build
import android.os.IBinder
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat

class PatchExecutorService : Service() {
    private val binder = LocalBinder()
    private var isRunning = false
    private var currentPatch = ""
    private var progress = 0
    private var totalBlocks = 0

    companion object {
        const val NOTIFICATION_CHANNEL_ID = "patch_executor_channel"
        const val NOTIFICATION_ID = 1001
        const val ACTION_STOP = "com.patchapp.patch_parser.STOP_EXECUTION"
    }

    inner class LocalBinder : Binder() {
        fun getService(): PatchExecutorService = this@PatchExecutorService
    }

    override fun onBind(intent: Intent?): IBinder = binder

    override fun onCreate() {
        super.onCreate()
        createNotificationChannel()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopExecution()
                stopForeground(STOP_FOREGROUND_REMOVE)
                stopSelf()
                return START_NOT_STICKY
            }
        }
        return START_STICKY
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val channel = NotificationChannel(
                NOTIFICATION_CHANNEL_ID,
                "Patch Executor",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Shows patch execution progress"
                setShowBadge(false)
            }
            
            val notificationManager = getSystemService(NotificationManager::class.java)
            notificationManager.createNotificationChannel(channel)
        }
    }

    fun startExecution(patchName: String, totalBlocks: Int) {
        this.currentPatch = patchName
        this.totalBlocks = totalBlocks
        this.progress = 0
        this.isRunning = true

        startForeground(NOTIFICATION_ID, createNotification())
    }

    fun updateProgress(blockIndex: Int, blockName: String) {
        this.progress = blockIndex
        
        val notification = createNotification(
            title = "Executing: $currentPatch",
            text = "Block $blockIndex/$totalBlocks: $blockName",
            progress = blockIndex,
            max = totalBlocks
        )
        
        NotificationManagerCompat.from(this).notify(NOTIFICATION_ID, notification)
    }

    fun completeExecution(success: Boolean, summary: String) {
        isRunning = false
        
        val notification = createNotification(
            title = if (success) "Patch Complete ✓" else "Patch Failed ✗",
            text = summary,
            ongoing = false
        )
        
        NotificationManagerCompat.from(this).notify(NOTIFICATION_ID, notification)
        stopForeground(STOP_FOREGROUND_DETACH)
    }

    fun stopExecution() {
        isRunning = false
    }

    private fun createNotification(
        title: String = "Executing Patch...",
        text: String = "Preparing...",
        progress: Int = 0,
        max: Int = 0,
        ongoing: Boolean = true
    ): Notification {
        val stopIntent = Intent(this, PatchExecutorService::class.java).apply {
            action = ACTION_STOP
        }
        val stopPendingIntent = PendingIntent.getService(
            this, 0, stopIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val mainIntent = Intent(this, MainActivity::class.java)
        val mainPendingIntent = PendingIntent.getActivity(
            this, 0, mainIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val builder = NotificationCompat.Builder(this, NOTIFICATION_CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_menu_manage)
            .setContentTitle(title)
            .setContentText(text)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setOngoing(ongoing)
            .setContentIntent(mainPendingIntent)
            .setAutoCancel(!ongoing)

        if (ongoing) {
            builder.addAction(android.R.drawable.ic_menu_close_clear_cancel, "Stop", stopPendingIntent)
        }

        if (max > 0) {
            builder.setProgress(max, progress, false)
        }

        return builder.build()
    }
}
