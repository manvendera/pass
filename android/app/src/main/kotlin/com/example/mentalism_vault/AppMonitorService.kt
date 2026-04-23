package com.example.mentalism_vault

import android.accessibilityservice.AccessibilityService
import android.content.Intent
import android.view.accessibility.AccessibilityEvent
import android.content.SharedPreferences

class AppMonitorService : AccessibilityService() {

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType == AccessibilityEvent.TYPE_WINDOW_STATE_CHANGED) {
            val packageName = event.packageName?.toString()
            if (packageName != null) {
                // Read locked apps from SharedPreferences
                val prefs = getSharedPreferences("FlutterSharedPreferences", MODE_PRIVATE)
                val lockedAppsRaw = prefs.getString("flutter.locked_apps", "") ?: ""
                
                if (lockedAppsRaw.contains(packageName)) {
                    showLockOverlay(packageName)
                }
            }
        }
    }

    override fun onInterrupt() {}

    private fun showLockOverlay(packageName: String) {
        val intent = Intent(this, LockOverlayActivity::class.java)
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
        intent.putExtra("PACKAGE_NAME", packageName)
        startActivity(intent)
    }
}
