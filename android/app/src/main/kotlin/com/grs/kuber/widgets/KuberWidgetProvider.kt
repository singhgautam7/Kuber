package com.grs.kuber.widgets

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.os.Bundle

/**
 * Base of every Kuber home-screen widget. A provider is a few lines: its
 * [WidgetKind] is looked up from its class name in [WidgetKind], and rendering,
 * sizes, options and the midnight alarm are shared (see WidgetUpdater).
 */
abstract class KuberWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        val name = javaClass.simpleName
        for (id in appWidgetIds) WidgetUpdater.update(context, appWidgetManager, id, name)
        WidgetScheduler.schedule(context)
    }

    /** The user resized the widget: Android < 12 re-renders for the new size. */
    override fun onAppWidgetOptionsChanged(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int, newOptions: Bundle?,
    ) {
        WidgetUpdater.update(context, appWidgetManager, appWidgetId, javaClass.simpleName)
    }

    override fun onEnabled(context: Context) = WidgetScheduler.schedule(context)

    override fun onDeleted(context: Context, appWidgetIds: IntArray) = WidgetConfig.delete(context, appWidgetIds)

    override fun onDisabled(context: Context) {
        if (!WidgetUpdater.anyPlaced(context)) WidgetScheduler.cancel(context)
    }
}
