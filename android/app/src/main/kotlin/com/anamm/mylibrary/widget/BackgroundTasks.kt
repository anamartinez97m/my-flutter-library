package com.anamm.mylibrary.widget

import android.content.BroadcastReceiver
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.util.Log
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

/**
 * Runs `homeWidgetBackgroundMain` in a short-lived Flutter engine, so app
 * logic (reading reminders) reacts to widget timer actions while the app is
 * closed. When the app is running, its own engine handles `timerChanged`.
 */
object BackgroundTasks {
    private const val CHANNEL = "com.anamm.mylibrary/home_widget_background"
    private const val ENTRYPOINT = "homeWidgetBackgroundMain"
    private const val TIMEOUT_MS = 9_000L

    private val handler = Handler(Looper.getMainLooper())
    private var engine: FlutterEngine? = null
    private var rerun = false
    private val pending = mutableListOf<BroadcastReceiver.PendingResult>()

    /** Must be called on the main thread. */
    fun run(context: Context, result: BroadcastReceiver.PendingResult?) {
        result?.let { pending.add(it) }
        if (engine != null) {
            rerun = true
            return
        }
        val appContext = context.applicationContext
        try {
            val loader = FlutterInjector.instance().flutterLoader()
            loader.startInitialization(appContext)
            loader.ensureInitializationCompleteAsync(appContext, null, handler) {
                start(appContext, loader.findAppBundlePath())
            }
        } catch (e: Exception) {
            Log.e("ReadingWidget", "Background engine failed to start", e)
            finish()
        }
    }

    private fun start(context: Context, bundlePath: String) {
        val newEngine = FlutterEngine(context)
        engine = newEngine
        rerun = false
        MethodChannel(newEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, reply ->
            if (call.method == "done") {
                reply.success(null)
                handler.post { onDone(context, newEngine) }
            } else {
                reply.notImplemented()
            }
        }
        handler.postDelayed({ onDone(context, newEngine) }, TIMEOUT_MS)
        newEngine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(bundlePath, ENTRYPOINT),
        )
    }

    private fun onDone(context: Context, finished: FlutterEngine) {
        if (engine !== finished) return
        handler.removeCallbacksAndMessages(null)
        engine = null
        finished.destroy()
        if (rerun) {
            run(context, null)
        } else {
            finish()
        }
    }

    private fun finish() {
        pending.forEach { it.finish() }
        pending.clear()
    }
}
