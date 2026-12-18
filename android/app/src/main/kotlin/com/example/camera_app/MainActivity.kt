package com.example.camera_app

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL = "camera_app/lifecycle"
    private lateinit var lifecycleChannel: MethodChannel

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

    lifecycleChannel = MethodChannel(
       flutterEngine.dartExecutor.binaryMessenger,
       CHANNEL
      )
    }
    override fun onResume() {
        super.onResume()
        if (::lifecycleChannel.isInitialized) {
        lifecycleChannel.invokeMethod("lifecycleEvent", "Resumed")
    }
    }
    
    override fun onPause() {
         if (::lifecycleChannel.isInitialized) {
        lifecycleChannel.invokeMethod("lifecycleEvent", "Paused")
         }
         super.onPause()
       
    }    
}
