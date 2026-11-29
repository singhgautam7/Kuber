package com.grs.kuber.widgets

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.net.Uri
import org.json.JSONObject

/** The widget data store and the shared intent helpers. */
object WidgetData {
    /**
     * Widget data store. The file name is the one the home_widget plugin used,
     * so widgets placed before the switch keep their last data.
     */
    const val PREFS = "HomeWidgetPreferences"

    fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun json(prefs: SharedPreferences, key: String): JSONObject? {
        val raw = prefs.getString(key, null)?.takeIf { it.isNotBlank() } ?: return null
        return try { JSONObject(raw) } catch (_: Throwable) { null }
    }

    /** A PendingIntent that opens the app at kuber://app/<path> (handled by MainActivity). */
    fun deepLink(context: Context, path: String, requestKey: String): PendingIntent {
        val intent = Intent(Intent.ACTION_VIEW, Uri.parse("kuber://app/$path")).apply {
            setPackage(context.packageName)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        }
        return PendingIntent.getActivity(
            context, requestKey.hashCode(), intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
