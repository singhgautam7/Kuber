package com.grs.kuber.widgets

import org.json.JSONArray
import org.json.JSONObject
import java.util.Calendar
import java.util.TimeZone

/** Local-calendar day maths shared with Dart's `WidgetPayloads.epochDay`. */
object Days {
    private const val DAY = 86_400_000L

    /** Whole days since 1970-01-01 for the local date of [millis]. */
    fun epochDay(millis: Long = System.currentTimeMillis()): Int {
        val local = millis + TimeZone.getDefault().getOffset(millis)
        return Math.floorDiv(local, DAY).toInt()
    }

    fun monthOf(millis: Long = System.currentTimeMillis()): Int {
        val c = Calendar.getInstance(); c.timeInMillis = millis
        return c.get(Calendar.YEAR) * 12 + c.get(Calendar.MONTH)
    }

    /** Epoch day of the first day of today's month. */
    fun monthStart(millis: Long = System.currentTimeMillis()): Int {
        val c = Calendar.getInstance(); c.timeInMillis = millis
        c.set(Calendar.DAY_OF_MONTH, 1)
        return epochDay(c.timeInMillis)
    }

    /** Epoch day of this week's Monday. */
    fun weekStart(millis: Long = System.currentTimeMillis()): Int {
        val today = epochDay(millis)
        // 1970-01-01 was a Thursday: (epochDay + 3) mod 7 is 0 on Monday.
        return today - Math.floorMod(today + 3, 7)
    }

    /** Millis of the next local midnight after [now]. */
    fun nextMidnight(now: Long = System.currentTimeMillis()): Long {
        val c = Calendar.getInstance(); c.timeInMillis = now
        c.set(Calendar.HOUR_OF_DAY, 0); c.set(Calendar.MINUTE, 0)
        c.set(Calendar.SECOND, 0); c.set(Calendar.MILLISECOND, 0)
        c.add(Calendar.DAY_OF_MONTH, 1)
        return c.timeInMillis
    }

    /** UTC millis of a local calendar day, for formatting with a UTC formatter. */
    fun dayMillis(epochDay: Int): Long = epochDay * DAY
}

/**
 * The per-day / per-month spending series Flutter writes under `wseries`
 * (`WidgetPayloads.series`). Values are looked up by calendar day, so after
 * midnight (no Flutter) "today" moves on and days beyond the last sync read 0;
 * net and Trends are computed here from it.
 */
class Series(private val j: JSONObject) {
    private val anchor = j.optInt("anchor")
    private val mAnchor = j.optInt("mAnchor")
    private val dExp = arr("dExp")
    private val dInc = arr("dInc")
    private val dN = arr("dN")
    private val mExp = arr("mExp")
    private val mInc = arr("mInc")
    private val mN = arr("mN")

    private fun arr(k: String): DoubleArray {
        val a: JSONArray = j.optJSONArray(k) ?: return DoubleArray(0)
        return DoubleArray(a.length()) { a.optDouble(it, 0.0) }
    }

    private fun at(a: DoubleArray, day: Int): Double {
        val i = a.size - 1 - (anchor - day)
        return if (i in a.indices) a[i] else 0.0
    }

    private fun atM(a: DoubleArray, month: Int): Double {
        val i = a.size - 1 - (mAnchor - month)
        return if (i in a.indices) a[i] else 0.0
    }

    fun expense(day: Int) = at(dExp, day)
    fun income(day: Int) = at(dInc, day)
    fun count(day: Int) = at(dN, day).toInt()

    fun sum(from: Int, to: Int, f: (Int) -> Double): Double {
        var s = 0.0
        for (d in from..to) s += f(d)
        return s
    }

    fun monthExpense(month: Int) = atM(mExp, month)
    fun monthCount(month: Int) = atM(mN, month).toInt()

    companion object {
        fun parse(prefs: android.content.SharedPreferences): Series? =
            WidgetData.json(prefs, "wseries")?.takeIf { it.has("dExp") }?.let { Series(it) }
    }
}
