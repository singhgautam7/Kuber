package com.grs.kuber.widgets

import android.content.Context
import android.content.SharedPreferences

/**
 * The labels a widget draws. Flutter writes them in the app language under
 * `wstr` (keys are the ones in `WidgetSyncService.widgetStrings`); until the
 * first sync, or if the blob is missing, the same labels come from
 * `widget_strings.xml` in res/values and values-xx in the system language.
 */
class WidgetStrings(private val ctx: Context, prefs: SharedPreferences) {
    private val j = WidgetData.json(prefs, "wstr")

    operator fun get(key: String): String =
        j?.optString(key, "")?.takeIf { it.isNotEmpty() }
            ?: WIDGET_STRING_RES[key]?.let { ctx.getString(it) }
            ?: key

    /** A label with `{name}` placeholders replaced. */
    fun fmt(key: String, vararg args: Pair<String, String>): String {
        var s = get(key)
        for ((k, v) in args) s = s.replace("{$k}", v)
        return s
    }
}
