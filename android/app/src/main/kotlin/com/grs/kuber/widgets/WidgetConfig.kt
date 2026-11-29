package com.grs.kuber.widgets

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject

/**
 * Per-widget options, stored under `wcfg_<widgetId>` in the widget prefs (same
 * JSON as Dart's `WidgetOptions`). Colours, background and hide-amounts apply to
 * every widget; the rest is widget specific. Instances placed before 7.1.0 have
 * no `wcfg_` yet: [load] builds it from their old keys (and the retired
 * providers' defaults) and stores it.
 */
data class WidgetConfig(
    val mode: String = MODE_APP,
    val opacity: Int = 100,
    val hide: Boolean = false,
    val period: String = "month",
    val accountId: String? = null,
    val range: String = "7D",
    val buttons: List<String> = DEFAULT_BUTTONS,
) {
    fun toJson(): JSONObject = JSONObject().apply {
        put("mode", mode)
        put("opacity", opacity)
        put("hide", hide)
        put("period", period)
        if (accountId != null) put("accountId", accountId)
        put("range", range)
        put("buttons", JSONArray(buttons))
    }

    companion object {
        const val MODE_APP = "app"
        const val MODE_WALLPAPER = "wallpaper"
        const val MODE_LIGHT = "light"
        const val MODE_DARK = "dark"
        const val MAX_BUTTONS = 8
        val BUTTON_IDS = listOf("add", "voice", "recurring", "loan", "invest", "lend", "ask", "calc", "notes", "sms")
        val DEFAULT_BUTTONS = listOf("add", "voice", "recurring", "loan", "invest", "lend", "ask", "calc")
        val RANGES = listOf("7D", "4W", "6M")

        fun key(id: Int) = "wcfg_$id"
        fun accountKey(id: Int) = "acctwidget_$id" // 7.0 Account balance choice
        fun rangeKey(id: Int) = "trendswidget_$id" // 7.0 Trends choice; now the live range too

        fun exists(context: Context, id: Int) = WidgetData.prefs(context).contains(key(id))

        fun parse(j: JSONObject?): WidgetConfig {
            if (j == null) return WidgetConfig()
            val op = (j.optInt("opacity", 100).coerceIn(0, 100) / 10) * 10
            val btn = j.optJSONArray("buttons")?.let { a ->
                (0 until a.length()).map { a.optString(it) }.filter { it in BUTTON_IDS }.take(MAX_BUTTONS)
            }.orEmpty()
            return WidgetConfig(
                mode = j.optString("mode", MODE_APP).takeIf {
                    it in listOf(MODE_APP, MODE_WALLPAPER, MODE_LIGHT, MODE_DARK)
                } ?: MODE_APP,
                opacity = op,
                hide = j.optBoolean("hide", false),
                period = if (j.optString("period") == "week") "week" else "month",
                accountId = j.optString("accountId", "").takeIf { it.isNotBlank() },
                range = j.optString("range", "7D").takeIf { it in RANGES } ?: "7D",
                buttons = btn.ifEmpty { DEFAULT_BUTTONS },
            )
        }

        /**
         * The options of widget [id]. A widget without `wcfg_` is either a fresh
         * placement (defaults, not stored) or a pre-7.1.0 instance (migrated and
         * stored): the 7.0 Account balance / Trends keys, and the retired
         * providers' replacements (handoff Part F, "Retired designs").
         */
        fun load(context: Context, id: Int, provider: String): WidgetConfig {
            val prefs = WidgetData.prefs(context)
            prefs.getString(key(id), null)?.let { raw ->
                return try { parse(JSONObject(raw)) } catch (_: Throwable) { WidgetConfig() }
            }
            val migrated = migrate(prefs.getString(accountKey(id), null), prefs.getString(rangeKey(id), null), provider)
                ?: return WidgetConfig()
            prefs.edit().putString(key(id), migrated.toJson().toString()).apply()
            return migrated
        }

        /** Pure mapping, kept free of Android types so it is easy to follow and mirror in Dart. */
        fun migrate(account: String?, range: String?, provider: String): WidgetConfig? = when (provider) {
            "ChartCompactWidgetProvider" -> WidgetConfig(range = "7D")
            "QuickActionsWidgetProvider" -> WidgetConfig(buttons = listOf("add", "recurring", "ask", "sms"))
            "QuickActionsExtendedWidgetProvider" ->
                WidgetConfig(buttons = listOf("add", "recurring", "loan", "invest", "lend", "ask", "calc", "notes"))
            "AccountBalanceWidgetProvider" -> account?.let { WidgetConfig(accountId = it) }
            "ChartWithRangeWidgetProvider" -> range?.takeIf { it in RANGES }?.let { WidgetConfig(range = it) }
            else -> null
        }

        fun save(context: Context, id: Int, cfg: WidgetConfig) {
            val edit = WidgetData.prefs(context).edit().putString(key(id), cfg.toJson().toString())
            // The in-widget chips move the live range; saving the settings resets it.
            edit.putString(rangeKey(id), cfg.range)
            edit.apply()
        }

        fun delete(context: Context, ids: IntArray) {
            val edit = WidgetData.prefs(context).edit()
            for (id in ids) edit.remove(key(id)).remove(accountKey(id)).remove(rangeKey(id))
            edit.apply()
        }
    }
}
