package com.grs.kuber.widgets

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/**
 * The only timer widgets use: one inexact alarm at the next local midnight that
 * redraws every placed widget from the stored per-day data (no Flutter, no
 * process work beyond the redraw), re-armed after each firing. The same receiver
 * handles date, time and time-zone changes, boot and app updates. Date-driven
 * widgets (month net, Today, calendar, "Today" labels) call nothing themselves:
 * they just read [Days] when [WidgetUpdater.updateAll] renders them.
 *
 * API for new widgets: place one (providers call [schedule] from onUpdate and
 * onEnabled; it is idempotent), render date-driven content from [Days]; to force
 * a redraw call [WidgetUpdater.updateAll] / [WidgetUpdater.updateProvider].
 */
object WidgetScheduler {
    const val ACTION_MIDNIGHT = "com.grs.kuber.widgets.MIDNIGHT"

    private fun pending(ctx: Context): PendingIntent = PendingIntent.getBroadcast(
        ctx, 7101,
        Intent(ctx, WidgetDateReceiver::class.java).setAction(ACTION_MIDNIGHT),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    /** Arms the alarm for the next local midnight (+5 s so the date has turned). */
    fun schedule(ctx: Context) {
        val am = ctx.getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        // Inexact on purpose: no exact-alarm permission, the system may batch it.
        am.set(AlarmManager.RTC, Days.nextMidnight() + 5_000L, pending(ctx))
    }

    fun cancel(ctx: Context) {
        (ctx.getSystemService(Context.ALARM_SERVICE) as? AlarmManager)?.cancel(pending(ctx))
    }
}

/** Midnight, date / time / time-zone change, boot and app update: redraw and re-arm. */
class WidgetDateReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (!WidgetUpdater.anyPlaced(context)) {
            WidgetScheduler.cancel(context)
            return
        }
        WidgetUpdater.updateAll(context)
        WidgetScheduler.schedule(context)
    }
}
