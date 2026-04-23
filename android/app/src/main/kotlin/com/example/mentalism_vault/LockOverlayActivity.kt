package com.example.mentalism_vault

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity

class LockOverlayActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(
            WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED
                    or WindowManager.LayoutParams.FLAG_DISMISS_KEYGUARD
                    or WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                    or WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
        )
    }

    override fun getInitialRoute(): String {
        val packageName = intent.getStringExtra("PACKAGE_NAME") ?: ""
        return "/lock_screen?package=$packageName"
    }
}
