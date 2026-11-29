package com.grs.kuber.widgets

import android.content.Context
import android.graphics.Color
import android.os.Build
import androidx.core.content.ContextCompat
import com.grs.kuber.R
import org.json.JSONObject

/**
 * The colour roles every widget draws with (a small M3 subset). One path for the
 * four modes (handoff Part F): App accent, Wallpaper colours (Android 12+),
 * Light, Dark. Values come from colour resources (`widget_scheme*.xml`,
 * `colors.xml`) or, for App accent, from the `theme_scheme` blob Flutter writes
 * (the active Kuber family in light and dark, so all families work); no hex here.
 */
class WidgetScheme(
    val surface: Int,
    val container: Int,
    val onSurface: Int,
    val onVariant: Int,
    val primary: Int,
    val onPrimary: Int,
    val primaryContainer: Int,
    val onPrimaryContainer: Int,
    val outline: Int,
    val income: Int,
    val expense: Int,
    val warning: Int,
    /** Tonal buttons and tiles (quick actions, Quick add, small action pills). */
    val secondaryContainer: Int = primaryContainer,
    val onSecondaryContainer: Int = onPrimaryContainer,
) {
    companion object {
        /** Wallpaper colours need Android 12 (the system palette). */
        val wallpaperSupported: Boolean get() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S

        fun resolve(ctx: Context, mode: String, prefs: android.content.SharedPreferences): WidgetScheme = when (mode) {
            WidgetConfig.MODE_LIGHT -> fixed(ctx, "wl")
            WidgetConfig.MODE_DARK -> fixed(ctx, "wd")
            WidgetConfig.MODE_WALLPAPER -> if (wallpaperSupported) fixed(ctx, "wdyn") else app(ctx, prefs)
            else -> app(ctx, prefs)
        }

        private fun c(ctx: Context, id: Int) = ContextCompat.getColor(ctx, id)

        private fun fixed(ctx: Context, p: String): WidgetScheme = when (p) {
            "wl" -> WidgetScheme(
                c(ctx, R.color.wl_surface), c(ctx, R.color.wl_container), c(ctx, R.color.wl_on_surface),
                c(ctx, R.color.wl_on_variant), c(ctx, R.color.wl_primary), c(ctx, R.color.wl_on_primary),
                c(ctx, R.color.wl_primary_container), c(ctx, R.color.wl_on_primary_container),
                c(ctx, R.color.wl_outline_variant), c(ctx, R.color.wl_income), c(ctx, R.color.wl_expense),
                c(ctx, R.color.wl_warning),
                c(ctx, R.color.wl_secondary_container), c(ctx, R.color.wl_on_secondary_container),
            )
            "wd" -> WidgetScheme(
                c(ctx, R.color.wd_surface), c(ctx, R.color.wd_container), c(ctx, R.color.wd_on_surface),
                c(ctx, R.color.wd_on_variant), c(ctx, R.color.wd_primary), c(ctx, R.color.wd_on_primary),
                c(ctx, R.color.wd_primary_container), c(ctx, R.color.wd_on_primary_container),
                c(ctx, R.color.wd_outline_variant), c(ctx, R.color.wd_income), c(ctx, R.color.wd_expense),
                c(ctx, R.color.wd_warning),
                c(ctx, R.color.wd_secondary_container), c(ctx, R.color.wd_on_secondary_container),
            )
            else -> WidgetScheme( // wdyn: light/dark follows the system through values / values-night
                c(ctx, R.color.wdyn_surface), c(ctx, R.color.wdyn_container), c(ctx, R.color.wdyn_on_surface),
                c(ctx, R.color.wdyn_on_variant), c(ctx, R.color.wdyn_primary), c(ctx, R.color.wdyn_on_primary),
                c(ctx, R.color.wdyn_primary_container), c(ctx, R.color.wdyn_on_primary_container),
                c(ctx, R.color.wdyn_outline_variant), c(ctx, R.color.wdyn_income), c(ctx, R.color.wdyn_expense),
                c(ctx, R.color.wdyn_warning),
                c(ctx, R.color.wdyn_secondary_container), c(ctx, R.color.wdyn_on_secondary_container),
            )
        }

        private fun isNight(ctx: Context) =
            (ctx.resources.configuration.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK) ==
                android.content.res.Configuration.UI_MODE_NIGHT_YES

        /** App accent: the family blob from Flutter, else the Signature resources. */
        private fun app(ctx: Context, prefs: android.content.SharedPreferences): WidgetScheme {
            val blob = WidgetData.json(prefs, "theme_scheme")
            val j = blob?.optJSONObject(if (isNight(ctx)) "dark" else "light")
            if (j != null) {
                try { return fromJson(j) } catch (_: Throwable) {}
            }
            val surface = c(ctx, R.color.kuber_surface_card)
            val primary = c(ctx, R.color.kuber_primary)
            return WidgetScheme(
                surface, over(c(ctx, R.color.kuber_surface_muted), surface), c(ctx, R.color.kuber_text_primary),
                c(ctx, R.color.kuber_text_secondary), primary, c(ctx, R.color.w_white),
                over(c(ctx, R.color.kuber_primary_subtle), surface), primary,
                over(c(ctx, R.color.kuber_border), surface), c(ctx, R.color.kuber_income),
                c(ctx, R.color.kuber_expense), c(ctx, R.color.kuber_warning_amber),
            )
        }

        private fun over(top: Int, bottom: Int) = androidx.core.graphics.ColorUtils.compositeColors(top, bottom)

        private fun col(j: JSONObject, k: String) = Color.parseColor(j.getString(k))

        fun fromJson(j: JSONObject) = WidgetScheme(
            col(j, "surface"), col(j, "container"), col(j, "onSurface"), col(j, "onVariant"),
            col(j, "primary"), col(j, "onPrimary"), col(j, "primaryContainer"),
            col(j, "onPrimaryContainer"), col(j, "outline"), col(j, "income"), col(j, "expense"),
            col(j, "warning"),
            if (j.has("secondaryContainer")) col(j, "secondaryContainer") else col(j, "primaryContainer"),
            if (j.has("onSecondaryContainer")) col(j, "onSecondaryContainer") else col(j, "onPrimaryContainer"),
        )
    }
}
