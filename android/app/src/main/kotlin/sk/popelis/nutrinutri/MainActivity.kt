package sk.popelis.nutrinutri

import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import com.google.android.gms.oss.licenses.OssLicensesMenuActivity

class MainActivity : FlutterFragmentActivity() {
    private val LICENSES_CHANNEL = "sk.popelis.nutrinutri/licenses"
    private val NOTIFICATIONS_CHANNEL = "sk.popelis.nutrinutri/notifications"
    private val HEALTH_CHANNEL = "sk.popelis.nutrinutri/health"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, LICENSES_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "showLicenses") {
                startActivity(Intent(this, OssLicensesMenuActivity::class.java))
                result.success(null)
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, NOTIFICATIONS_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "openNotificationSettings" -> {
                    val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                            .putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
                    } else {
                        Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                            .setData(Uri.parse("package:$packageName"))
                    }
                    try {
                        startActivity(intent)
                        result.success(null)
                    } catch (error: Exception) {
                        result.error("settings_unavailable", error.message, null)
                    }
                }
                "isIgnoringBatteryOptimizations" -> {
                    val power = getSystemService(Context.POWER_SERVICE) as PowerManager
                    result.success(power.isIgnoringBatteryOptimizations(packageName))
                }
                "requestIgnoreBatteryOptimizations" -> {
                    val intent = Intent(
                        Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
                        Uri.parse("package:$packageName")
                    )
                    try {
                        startActivity(intent)
                        result.success(null)
                    } catch (error: Exception) {
                        result.error("settings_unavailable", error.message, null)
                    }
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, HEALTH_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "openHealthConnectSettings") {
                try {
                    startActivity(Intent("androidx.health.ACTION_HEALTH_CONNECT_SETTINGS"))
                    result.success(null)
                } catch (error: Exception) {
                    try {
                        val fallback = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                            .setData(Uri.parse("package:com.google.android.apps.healthdata"))
                        startActivity(fallback)
                        result.success(null)
                    } catch (fallbackError: Exception) {
                        result.error("settings_unavailable", fallbackError.message, null)
                    }
                }
            } else {
                result.notImplemented()
            }
        }
    }
}
