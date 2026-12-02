package com.grs.kuber.widgets

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF

/**
 * Small bitmaps for the shapes RemoteViews cannot draw (bars, donut, progress,
 * ring). Drawn natively with the widget's own colours, only when a widget is
 * rendered, at <= 2x density (widget bitmaps count against the host's memory
 * budget). Shapes are never hidden by Hide amounts.
 */
object Charts {
    private fun paint(color: Int) = Paint(Paint.ANTI_ALIAS_FLAG).apply { this.color = color }

    private fun bmp(w: Int, h: Int) =
        Bitmap.createBitmap(w.coerceAtLeast(2), h.coerceAtLeast(2), Bitmap.Config.ARGB_8888)

    /** Vertical bars, the [highlight] one in [hi], the rest in [lo]. */
    fun bars(values: List<Double>, highlight: Int, wPx: Int, hPx: Int, hi: Int, lo: Int, gapPx: Float): Bitmap {
        val b = bmp(wPx, hPx)
        if (values.isEmpty()) return b
        val c = Canvas(b)
        val max = (values.maxOrNull() ?: 0.0).takeIf { it > 0 } ?: 1.0
        val n = values.size
        val bw = (b.width - gapPx * (n - 1)) / n
        val maxR = 4f * android.content.res.Resources.getSystem().displayMetrics.density
        for (i in 0 until n) {
            val h = (values[i] / max * b.height).toFloat().coerceAtLeast(b.height * 0.06f)
            val x = i * (bw + gapPx)
            val r = RectF(x, b.height - h, x + bw, b.height.toFloat())
            // Same rule as KuberBarStyle: min(4dp, quarter width, half height), all corners.
            val rad = minOf(maxR, bw * 0.25f, h / 2f).coerceAtLeast(0f)
            c.drawRoundRect(r, rad, rad, paint(if (i == highlight) hi else lo))
        }
        return b
    }

    /** Donut: [fracs] sum to 1, drawn clockwise from the top with a thin gap. */
    fun donut(fracs: List<Double>, colors: List<Int>, sizePx: Int, thicknessPx: Float, track: Int): Bitmap {
        val b = bmp(sizePx, sizePx)
        val c = Canvas(b)
        val inset = thicknessPx / 2
        val r = RectF(inset, inset, b.width - inset, b.height - inset)
        val p = paint(track).apply { style = Paint.Style.STROKE; strokeWidth = thicknessPx }
        c.drawArc(r, 0f, 360f, false, p)
        var start = -90f
        val gap = if (fracs.size > 1) 3f else 0f
        for (i in fracs.indices) {
            val sweep = (fracs[i] * 360.0).toFloat()
            if (sweep <= 0f) continue
            p.color = colors[i]
            c.drawArc(r, start + gap / 2, (sweep - gap).coerceAtLeast(1f), false, p)
            start += sweep
        }
        return b
    }

    /** Rounded progress bar. */
    fun bar(frac: Double, wPx: Int, hPx: Int, fill: Int, track: Int): Bitmap {
        val b = bmp(wPx, hPx)
        val c = Canvas(b)
        val rad = b.height / 2f
        c.drawRoundRect(RectF(0f, 0f, b.width.toFloat(), b.height.toFloat()), rad, rad, paint(track))
        val w = (b.width * frac.coerceIn(0.0, 1.0)).toFloat()
        if (w > 0f) c.drawRoundRect(RectF(0f, 0f, w.coerceAtLeast(b.height.toFloat()), b.height.toFloat()), rad, rad, paint(fill))
        return b
    }

    /** Income / expense split: the income share on the left. */
    fun split(incomeFrac: Double, wPx: Int, hPx: Int, left: Int, right: Int): Bitmap {
        val b = bmp(wPx, hPx)
        val c = Canvas(b)
        val rad = b.height / 2f
        val gap = 4f
        val x = (b.width * incomeFrac.coerceIn(0.0, 1.0)).toFloat()
        c.drawRoundRect(RectF(0f, 0f, (x - gap / 2).coerceAtLeast(0f), b.height.toFloat()), rad, rad, paint(left))
        c.drawRoundRect(RectF((x + gap / 2).coerceAtMost(b.width.toFloat()), 0f, b.width.toFloat(), b.height.toFloat()), rad, rad, paint(right))
        return b
    }

    /** Ring (budget 2x2): [frac] of the circle in [fill] over [track]. */
    fun ring(frac: Double, sizePx: Int, thicknessPx: Float, fill: Int, track: Int): Bitmap {
        val b = bmp(sizePx, sizePx)
        val c = Canvas(b)
        val inset = thicknessPx / 2
        val r = RectF(inset, inset, b.width - inset, b.height - inset)
        val p = paint(track).apply {
            style = Paint.Style.STROKE; strokeWidth = thicknessPx; strokeCap = Paint.Cap.ROUND
        }
        c.drawArc(r, 0f, 360f, false, p)
        p.color = fill
        c.drawArc(r, -90f, (360.0 * frac.coerceIn(0.0, 1.0)).toFloat().coerceAtLeast(2f), false, p)
        return b
    }
}
