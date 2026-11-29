package com.grs.kuber.widgets

import android.content.Context
import android.content.SharedPreferences

/** Kept for MainActivity's widget channel; the store itself lives in [WidgetData]. */
object WidgetCommon {
    fun data(context: Context): SharedPreferences = WidgetData.prefs(context)
}
