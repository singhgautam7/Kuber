package com.grs.kuber.widgets

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.os.Build
import android.util.Log
import android.util.SizeF
import android.widget.RemoteViews
import com.grs.kuber.R

/**
 * The one place a widget instance is rendered and pushed. Android 12+ gets a
 * RemoteViews size map (one layout per step, the launcher picks); older
 * Android renders once for the size in the widget options and again from
 * `onAppWidgetOptionsChanged` when the user resizes (the fallback, logged once
 * per process below).
 */
object WidgetUpdater {
    private const val TAG = "KuberWidgets"
    private var loggedFallback = false

    fun simpleName(mgr: AppWidgetManager, id: Int): String? =
        mgr.getAppWidgetInfo(id)?.provider?.className?.substringAfterLast('.')

    fun update(ctx: Context, mgr: AppWidgetManager, id: Int, providerName: String) {
        val kind = WidgetKind.forProvider(providerName) ?: return
        try {
            val prefs = WidgetData.prefs(ctx)
            val cfg = WidgetConfig.load(ctx, id, providerName)
            // Drawn without its settings step (a pin request): store the defaults so
            // long press > settings says "Save", not "Add widget".
            if (!WidgetConfig.exists(ctx, id)) WidgetConfig.save(ctx, id, cfg)
            val views = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val map = LinkedHashMap<SizeF, RemoteViews>()
                for ((w, h) in sizesFromOptions(mgr, id) ?: Grid.keys(kind).map { it.first.toFloat() to it.second.toFloat() }) {
                    map[SizeF(w, h)] = render(ctx, kind, id, cfg, prefs, w, h)
                }
                RemoteViews(map)
            } else {
                if (!loggedFallback) {
                    loggedFallback = true
                    Log.i(TAG, "Android < 12: one layout per resize (appWidgetOptions), no size map, no Wallpaper colours")
                }
                val (w, h) = sizeFromOptions(mgr, id, kind)
                render(ctx, kind, id, cfg, prefs, w, h)
            }
            mgr.updateAppWidget(id, views)
        } catch (t: Throwable) {
            Log.w(TAG, "update $providerName/$id failed", t)
        }
    }

    private fun render(
        ctx: Context, kind: WidgetKind, id: Int, cfg: WidgetConfig,
        prefs: android.content.SharedPreferences, w: Float, h: Float,
    ): RemoteViews = WidgetRenderers.render(Ui(ctx, kind, id, cfg, prefs, w, h))

    /**
     * The sizes the launcher really gives this instance (portrait, landscape), so
     * each layout is built for the space it fills: lists count rows from the real
     * height and nothing is left blank. Floored so the launcher's rounding never
     * makes a key "not fit". Null before the launcher has reported them.
     */
    private fun sizesFromOptions(mgr: AppWidgetManager, id: Int): List<Pair<Float, Float>>? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return null
        val list = mgr.getAppWidgetOptions(id)
            .getParcelableArrayList<SizeF>(AppWidgetManager.OPTION_APPWIDGET_SIZES)
            ?.filter { it.width > 0f && it.height > 0f }
            ?.map { kotlin.math.floor(it.width) to kotlin.math.floor(it.height) }
            ?.distinct()
        return list?.takeIf { it.isNotEmpty() }?.take(4)
    }

    private fun sizeFromOptions(mgr: AppWidgetManager, id: Int, kind: WidgetKind): Pair<Float, Float> {
        val o = mgr.getAppWidgetOptions(id)
        // Launchers report both orientations; min width x max height is the portrait box.
        val w = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)
        val h = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0)
        if (w > 0 && h > 0) return w.toFloat() to h.toFloat()
        return Grid.minDp(kind.default.cols).toFloat() to Grid.minDp(kind.default.rows).toFloat()
    }

    /** Redraws every placed instance of the provider with this simple class name. */
    fun updateProvider(ctx: Context, providerName: String) {
        val mgr = AppWidgetManager.getInstance(ctx)
        val ids = mgr.getAppWidgetIds(ComponentName(ctx, "com.grs.kuber.widgets.$providerName"))
        for (id in ids) update(ctx, mgr, id, providerName)
    }

    /** Redraws every placed Kuber widget (midnight, time zone change, boot). */
    fun updateAll(ctx: Context) {
        for (p in WidgetKind.providers) updateProvider(ctx, p)
    }

    fun anyPlaced(ctx: Context): Boolean {
        val mgr = AppWidgetManager.getInstance(ctx)
        return WidgetKind.providers.any {
            mgr.getAppWidgetIds(ComponentName(ctx, "com.grs.kuber.widgets.$it")).isNotEmpty()
        }
    }

    /** Placeholder shown until the first update. */
    fun loadingLayout(): Int = R.layout.w_loading
}
