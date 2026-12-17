package ro.cristiancasapu.joculcarlei

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.speech.tts.TextToSpeech
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CANAL_TTS)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "instaleazaDate" -> result.success(
                        porneste(
                            Intent(TextToSpeech.Engine.ACTION_INSTALL_TTS_DATA)
                                .setPackage(MOTOR_GOOGLE)
                        )
                    )
                    "deschideMagazinTts" -> result.success(
                        porneste(Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=$MOTOR_GOOGLE"))) ||
                            porneste(
                                Intent(
                                    Intent.ACTION_VIEW,
                                    Uri.parse("https://play.google.com/store/apps/details?id=$MOTOR_GOOGLE")
                                )
                            )
                    )
                    else -> result.notImplemented()
                }
            }
    }

    private fun porneste(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: ActivityNotFoundException) {
        false
    } catch (e: SecurityException) {
        false
    }

    companion object {
        private const val CANAL_TTS = "ro.cristiancasapu.joculcarlei/tts"
        private const val MOTOR_GOOGLE = "com.google.android.tts"
    }
}
