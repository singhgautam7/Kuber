package com.grs.kuber.widgets

import org.json.JSONObject
import java.util.Locale

/**
 * Formats amounts the way the app does (same rules as `AppFormatter.formatCurrency`),
 * from the spec Flutter writes under `wmeta`. Net and Trends are computed here from
 * the per-day series so they roll over at midnight without Flutter.
 */
class Money(meta: JSONObject?) {
    private val sym = meta?.optString("sym", "₹") ?: "₹"
    private val after = meta?.optBoolean("after", false) ?: false
    private val spaced = meta?.optBoolean("spaced", true) ?: true
    private val dec = meta?.optInt("dec", 2) ?: 2
    private val indian = meta?.optBoolean("indian", true) ?: true

    /** What an amount shows as on a widget with Hide amounts on. */
    val masked: String = meta?.optString("masked", "") ?.takeIf { it.isNotBlank() } ?: "$sym ••••"

    val locale: Locale = meta?.optString("locale", "")?.takeIf { it.isNotBlank() }
        ?.let { Locale.forLanguageTag(it) } ?: Locale.getDefault()

    fun format(amount: Double): String {
        val whole = amount % 1.0 == 0.0
        val d = if (whole || dec == 0) 0 else dec
        val num = group(String.format(Locale.US, "%.${d}f", Math.abs(amount)))
        val body = when {
            after -> "$num $sym"
            spaced -> "$sym $num"
            else -> "$sym$num"
        }
        return if (amount < 0) "-$body" else body
    }

    /** "+₹1,200" / "−₹1,200" (true minus), as the old widgets showed net. */
    fun signed(amount: Double): String =
        (if (amount >= 0) "+" else "−") + format(Math.abs(amount))

    private fun group(plain: String): String {
        val dot = plain.indexOf('.')
        val int = if (dot < 0) plain else plain.substring(0, dot)
        val frac = if (dot < 0) "" else plain.substring(dot)
        if (int.length <= 3) return plain
        val sb = StringBuilder()
        val head = int.substring(0, int.length - 3)
        val tail = int.substring(int.length - 3)
        val size = if (indian) 2 else 3
        var i = head.length
        val parts = ArrayList<String>()
        while (i > 0) {
            parts.add(0, head.substring(maxOf(0, i - size), i))
            i -= size
        }
        parts.forEach { sb.append(it).append(',') }
        sb.append(tail).append(frac)
        return sb.toString()
    }
}
