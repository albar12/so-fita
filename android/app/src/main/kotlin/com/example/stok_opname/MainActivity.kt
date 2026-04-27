package com.example.stok_opname

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.annotation.SuppressLint
import android.provider.Settings
import android.content.Context
import java.util.TimeZone
import android.os.Build
import java.time.ZoneId

class MainActivity : FlutterActivity() {
    /// method channel for get any data from native code
    /// First will get Device ID from Android [AndroidId]
    ///
    private val CHANNEL = "com.example.stok_opname"
    private val METHOD_GET_TIMEZONE = "getTimeZoneLocal"
    private val METHOD_GET_ANDROID_ID = "getDeviceId"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call,
                result ->
            if (call.method == METHOD_GET_ANDROID_ID) {
                try {
                    result.success(getAndroidId())
                } catch (e: Exception) {
                    result.error("Error Call Method Channel Get Device ID Android", e.message, null)
                }
            } else if (call.method == METHOD_GET_TIMEZONE) {
                try {
                    result.success(getLocalTimezone())
                } catch (e: Exception) {
                    result.error("Error Call Method Channel Get Device ID Android", e.message, null)
                }
            } else if (call.method == "isMockLocation") {
                val isMock = isMockLocationEnabled(this)
                result.success(isMock)
            } else {
                result.notImplemented()
            }
        }
    }

    private fun isMockLocationEnabled(context: Context): Boolean {
        return Settings.Secure.getInt(
            context.contentResolver,
            Settings.Secure.ALLOW_MOCK_LOCATION, 0
        ) != 0
    }

    private fun getLocalTimezone(): String {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            ZoneId.systemDefault().id
        } else {
            TimeZone.getDefault().id
        }
    }

    @SuppressLint("HardwareIds")
    private fun getAndroidId(): String {
        return Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID)
    }
}
