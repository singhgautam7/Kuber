package com.grs.kuber.widgets

import android.appwidget.AppWidgetManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/** Handles Trends range-chip taps: stores the live range of that instance and redraws it. */
class RangeSwitchReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != ACTION) return
        val widgetId = intent.getIntExtra("widgetId", AppWidgetManager.INVALID_APPWIDGET_ID)
        val range = intent.getStringExtra("range") ?: return
        if (widgetId == AppWidgetManager.INVALID_APPWIDGET_ID || range !in WidgetConfig.RANGES) return
        WidgetData.prefs(context).edit().putString(WidgetConfig.rangeKey(widgetId), range).apply()
        val mgr = AppWidgetManager.getInstance(context)
        WidgetUpdater.simpleName(mgr, widgetId)?.let { WidgetUpdater.update(context, mgr, widgetId, it) }
    }

    companion object {
        const val ACTION = "com.grs.kuber.widgets.RANGE_SWITCH"
    }
}
