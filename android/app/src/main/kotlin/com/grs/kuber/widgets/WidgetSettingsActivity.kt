package com.grs.kuber.widgets

import android.appwidget.AppWidgetManager
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject

/**
 * The one settings activity for every widget: opened by the launcher when a
 * widget is placed (the "Add widget" step) and from long press > Widget
 * settings (`android:widgetFeatures="reconfigurable"`, Android 9+; below that
 * only placement). Boots the Flutter engine onto `/widget-config/account`
 * (the generic settings screen; the old route name is kept so the router needs
 * no change) and answers the screen over [CHANNEL]:
 *  - `info`    -> {kind, provider, config, editing, sdk, width, height}
 *  - `confirm` -> saves the options JSON for this id, redraws, finishes OK
 *  - `cancel`  -> finishes CANCELED (a placement is then abandoned by the launcher)
 */
class WidgetSettingsActivity : FlutterFragmentActivity() {

    private var appWidgetId = AppWidgetManager.INVALID_APPWIDGET_ID

    override fun onCreate(savedInstanceState: Bundle?) {
        appWidgetId = intent?.extras?.getInt(
            AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID,
        ) ?: AppWidgetManager.INVALID_APPWIDGET_ID
        setResult(RESULT_CANCELED, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId))
        super.onCreate(savedInstanceState)
    }

    override fun getInitialRoute(): String = "/widget-config/account?widgetId=$appWidgetId"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            val mgr = AppWidgetManager.getInstance(this)
            val provider = WidgetUpdater.simpleName(mgr, appWidgetId)
            when (call.method) {
                "info" -> {
                    val kind = provider?.let { WidgetKind.forProvider(it) }
                    if (provider == null || kind == null) {
                        result.success(null)
                    } else {
                        val editing = WidgetConfig.exists(this, appWidgetId)
                        val cfg = WidgetConfig.load(this, appWidgetId, provider)
                        val o = mgr.getAppWidgetOptions(appWidgetId)
                        result.success(mapOf(
                            "kind" to kind.id,
                            "provider" to provider,
                            "config" to cfg.toJson().toString(),
                            "editing" to editing,
                            "sdk" to android.os.Build.VERSION.SDK_INT,
                            "width" to o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0),
                            "height" to o.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0),
                        ))
                    }
                }
                "confirm" -> {
                    val cfg = try {
                        WidgetConfig.parse(JSONObject(call.argument<String>("value") ?: "{}"))
                    } catch (_: Throwable) { WidgetConfig() }
                    WidgetConfig.save(this, appWidgetId, cfg)
                    provider?.let { WidgetUpdater.update(this, mgr, appWidgetId, it) }
                    WidgetScheduler.schedule(this)
                    setResult(RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, appWidgetId))
                    result.success(true)
                    finish()
                }
                "cancel" -> {
                    result.success(true)
                    finish()
                }
                else -> result.notImplemented()
            }
        }
    }

    companion object {
        const val CHANNEL = "com.grs.kuber/widget_config"
    }
}
