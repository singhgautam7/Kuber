package com.grs.kuber.widgets

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.util.TypedValue
import android.view.View
import android.widget.RemoteViews
import androidx.core.graphics.ColorUtils
import com.grs.kuber.R
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone

/**
 * The one UI toolkit every widget renders with: shell (background tint + opacity
 * + padding), header, states (empty, can't load), rows, pills, chips, quick
 * buttons, bitmaps. A renderer builds each child RemoteViews fully before it is
 * added to its parent (ids repeat between layouts, so setters must run on the
 * child). Colours come only from [s]; sizes follow the handoff (labelMedium 12,
 * titleSmall 14, titleLarge 22, headlineSmall 24, headlineMedium 28).
 */
class Ui(
    val ctx: Context,
    val kind: WidgetKind,
    val id: Int,
    val cfg: WidgetConfig,
    val prefs: SharedPreferences,
    val wDp: Float,
    val hDp: Float,
) {
    val s: WidgetScheme = WidgetScheme.resolve(ctx, cfg.mode, prefs)
    val str = WidgetStrings(ctx, prefs)
    val money = Money(WidgetData.json(prefs, "wmeta"))
    private val pkg = ctx.packageName
    val density: Float = ctx.resources.displayMetrics.density.coerceAtMost(2f)
    val fs: Float = ctx.resources.configuration.fontScale.coerceAtLeast(1f)

    /** Largest font: secondary lines go first, then rows. */
    val big: Boolean = fs > 1.3f
    val step: Cells = Grid.step(kind, wDp, hDp)
    val cols = step.cols
    val rows = step.rows
    val pad: Int = if (cols == 1 && rows == 1) 8 else if (rows == 1) 12 else 16
    val contentW: Float = wDp - 2 * pad
    val contentH: Float = hDp - 2 * pad
    val hide get() = cfg.hide

    fun rv(layout: Int) = RemoteViews(pkg, layout)
    fun px(dp: Float) = (dp * density).toInt()
    fun amt(formatted: String) = if (hide) money.masked else formatted

    /** Compact header (16 dp), for one-row widgets that also show a value and a line. */
    val headerCompactDp: Float get() = maxOf(16f, 12f * 1.3f * fs)

    /** Header height with the font scale applied (icon 16, labelMedium 12). */
    val headerDp: Float get() = maxOf(24f, 12f * 1.3f * fs + 4f)

    // ---- colours -------------------------------------------------------------------

    fun tint(v: RemoteViews, id: Int, color: Int) = v.setInt(id, "setColorFilter", color)

    /** [fg] at [a] over [base]: the tinted tile fill. */
    fun tone(fg: Int, a: Float = 0.2f, base: Int = s.surface): Int =
        ColorUtils.compositeColors(ColorUtils.setAlphaComponent(fg, (a * 255).toInt()), base)

    fun signColor(sign: String): Int = when (sign) {
        "income" -> s.income
        "expense" -> s.expense
        else -> s.onSurface
    }

    // ---- intents -------------------------------------------------------------------

    fun link(path: String, what: String): PendingIntent = WidgetData.deepLink(ctx, path, "$id:$what")

    /** Opens this widget's settings screen. */
    fun settings(): PendingIntent {
        val i = Intent(ctx, WidgetSettingsActivity::class.java)
            .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        return PendingIntent.getActivity(
            ctx, ("set:$id").hashCode(), i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    fun rangeIntent(range: String): PendingIntent {
        val i = Intent(ctx, RangeSwitchReceiver::class.java)
            .setAction(RangeSwitchReceiver.ACTION)
            .putExtra("widgetId", id).putExtra("range", range)
        return PendingIntent.getBroadcast(
            ctx, "rng:$id:$range".hashCode(), i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }

    // ---- shell ---------------------------------------------------------------------

    /**
     * The widget root: tinted background in its own view so only it fades with the
     * opacity setting (the handoff's text shadow at 0 % is not done: RemoteViews
     * cannot set a shadow; text stays opaque on any wallpaper through the scheme).
     */
    fun shell(tap: PendingIntent?, bg: Int = s.surface, pill: Boolean = false): RemoteViews {
        val v = rv(if (pill) R.layout.w_shell_pill else R.layout.w_shell)
        v.removeAllViews(R.id.w_content) // launchers reapply onto the old tree: without this every update appends again
        v.setInt(android.R.id.background, "setColorFilter", bg)
        v.setInt(android.R.id.background, "setImageAlpha", (cfg.opacity.coerceIn(0, 100) * 255) / 100)
        if (pill) {
            // Ask Kuber bar: min(cell, 64 dp) tall, centred; 14 dp before the circle, 12 after the text.
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                v.setViewLayoutHeight(R.id.w_bar, minOf(hDp, 64f), TypedValue.COMPLEX_UNIT_DIP)
            }
            v.setViewPadding(R.id.w_content, px(14f), 0, px(12f), 0)
            if (tap != null) v.setOnClickPendingIntent(R.id.w_root, tap)
            return v
        }
        val p = px(pad.toFloat())
        v.setViewPadding(R.id.w_content, p, p, p, p)
        if (tap != null) v.setOnClickPendingIntent(R.id.w_root, tap)
        return v
    }

    fun add(parent: RemoteViews, container: Int, child: RemoteViews) = parent.addView(container, child)

    fun content(root: RemoteViews, child: RemoteViews) = root.addView(R.id.w_content, child)

    fun spacer(root: RemoteViews, dp: Int) {
        content(root, rv(when (dp) { 4 -> R.layout.w_gap4; else -> R.layout.w_gap8 }))
    }

    fun flex(root: RemoteViews) = content(root, rv(R.layout.w_flex))

    // ---- text ----------------------------------------------------------------------

    fun styled(layout: Int, text: String, color: Int, sp: Float): RemoteViews {
        val v = rv(layout)
        v.setTextViewText(R.id.w_t, text)
        v.setTextColor(R.id.w_t, color)
        v.setTextViewTextSize(R.id.w_t, TypedValue.COMPLEX_UNIT_SP, sp)
        return v
    }

    /** bodySmall: secondary lines. */
    fun body(text: String, color: Int = s.onVariant, sp: Float = 12f) = styled(R.layout.w_text, text, color, sp)

    /** titleSmall and bigger: values and names. */
    fun title(text: String, color: Int = s.onSurface, sp: Float = 14f) = styled(R.layout.w_text_m, text, color, sp)

    /** A text link ("View all"), end aligned. */
    fun linkEnd(text: String, tap: PendingIntent): RemoteViews {
        val v = styled(R.layout.w_link_end, text, s.primary, 12f)
        v.setOnClickPendingIntent(R.id.w_t, tap)
        return v
    }

    fun linkInline(text: String, tap: PendingIntent): RemoteViews {
        val v = styled(R.layout.w_link, text, s.primary, 12f)
        v.setOnClickPendingIntent(R.id.w_t, tap)
        return v
    }

    // ---- header --------------------------------------------------------------------

    fun header(icon: Int, text: String, slot: RemoteViews? = null, compact: Boolean = false): RemoteViews {
        val v = rv(if (compact) R.layout.w_header_compact else R.layout.w_header)
        v.setImageViewResource(R.id.w_h_icon, icon)
        tint(v, R.id.w_h_icon, s.primary)
        v.setTextViewText(R.id.w_h_title, text)
        v.setTextColor(R.id.w_h_title, s.onVariant)
        if (slot != null) v.addView(R.id.w_h_slot, slot)
        return v
    }

    // ---- buttons -------------------------------------------------------------------

    /** 32 dp pill: filled (primary) or tonal, icon and optional text. */
    fun pill(icon: Int?, text: String?, filled: Boolean, tap: PendingIntent?): RemoteViews {
        val v = rv(R.layout.w_pill)
        val bg = if (filled) s.primary else s.secondaryContainer
        val fg = if (filled) s.onPrimary else s.onSecondaryContainer
        tint(v, R.id.w_p_bg, bg)
        if (icon != null) {
            v.setImageViewResource(R.id.w_p_icon, icon)
            tint(v, R.id.w_p_icon, fg)
        } else v.setViewVisibility(R.id.w_p_icon, View.GONE)
        if (text != null) {
            v.setTextViewText(R.id.w_p_text, text)
            v.setTextColor(R.id.w_p_text, fg)
        } else v.setViewVisibility(R.id.w_p_text, View.GONE)
        if (tap != null) v.setOnClickPendingIntent(R.id.w_p, tap)
        return v
    }

    /** 7D / 4W / 6M chips, [selected] highlighted; [taps] in the same order. */
    fun chips(selected: Int, taps: List<PendingIntent>): RemoteViews {
        val v = rv(R.layout.w_chips)
        tint(v, R.id.w_c_bg, s.container)
        val ids = listOf(
            Triple(R.id.w_c0, R.id.w_c0_bg, R.id.w_c0_t),
            Triple(R.id.w_c1, R.id.w_c1_bg, R.id.w_c1_t),
            Triple(R.id.w_c2, R.id.w_c2_bg, R.id.w_c2_t),
        )
        for ((i, t) in ids.withIndex()) {
            val on = i == selected
            tint(v, t.second, if (on) s.primary else s.container)
            v.setTextViewText(t.third, WidgetConfig.RANGES[i])
            v.setTextColor(t.third, if (on) s.onPrimary else s.onVariant)
            v.setOnClickPendingIntent(t.first, taps[i])
        }
        return v
    }

    // ---- states --------------------------------------------------------------------

    /** Empty / can't load: icon, one line, and (if any) one action. */
    fun state(icon: Int, text: String, action: RemoteViews?): RemoteViews {
        val oneRow = rows == 1
        val v = rv(if (oneRow) R.layout.w_state_row else R.layout.w_state_col)
        v.setImageViewResource(R.id.w_s_icon, icon)
        tint(v, R.id.w_s_icon, s.onVariant)
        v.setTextViewText(R.id.w_s_text, text)
        v.setTextColor(R.id.w_s_text, s.onVariant)
        if (action != null) v.addView(R.id.w_s_btn, action) else v.setViewVisibility(R.id.w_s_btn, View.GONE)
        return v
    }

    /** The action of an empty state: text pill, or icon only on a one-row widget. */
    fun stateAction(icon: Int, text: String, tap: PendingIntent): RemoteViews? =
        if (rows == 1 && cols == 1) null else pill(icon, if (rows == 1) null else text, false, tap)

    fun errorState(): RemoteViews = state(
        R.drawable.ic_w_cloud_off,
        if (rows == 1) str["cantLoad"] else str["cantLoadLong"],
        pill(R.drawable.ic_widget_refresh, if (rows == 1) null else str["tryAgain"], false, link("home", "retry")),
    )

    // ---- rows and bits -------------------------------------------------------------

    /** Tinted tile with a glyph. */
    fun tile(icon: Int, fg: Int, bg: Int, big40: Boolean = false): RemoteViews {
        val v = rv(if (big40) R.layout.w_tile40 else R.layout.w_tile32)
        tint(v, R.id.w_tl_bg, bg)
        v.setImageViewResource(R.id.w_tl_icon, icon)
        tint(v, R.id.w_tl_icon, fg)
        return v
    }

    /** 48 dp tile of the 1x1 widgets: a circle, or a 16 dp rounded square. */
    fun tile48(icon: Int, fg: Int, bg: Int, squircle: Boolean = false): RemoteViews {
        val v = rv(R.layout.w_tile48)
        if (squircle) v.setImageViewResource(R.id.w_tl_bg, R.drawable.w_squircle)
        tint(v, R.id.w_tl_bg, bg)
        v.setImageViewResource(R.id.w_tl_icon, icon)
        tint(v, R.id.w_tl_icon, fg)
        return v
    }

    /** 1 dp rule in the outline colour. */
    fun divider(): RemoteViews {
        val v = rv(R.layout.w_divider)
        tint(v, R.id.w_dv, s.outline)
        return v
    }

    /** List row: tile, title, optional subtitle and amount. */
    fun row(
        icon: Int, tileFg: Int, tileBg: Int, title: String, sub: String?, amount: String?,
        amountColor: Int, tap: PendingIntent?,
    ): RemoteViews {
        val v = rv(R.layout.w_row)
        tint(v, R.id.w_r_bg, tileBg)
        v.setImageViewResource(R.id.w_r_icon, icon)
        tint(v, R.id.w_r_icon, tileFg)
        v.setTextViewText(R.id.w_r_title, title)
        v.setTextColor(R.id.w_r_title, s.onSurface)
        if (sub.isNullOrEmpty()) v.setViewVisibility(R.id.w_r_sub, View.GONE) else {
            v.setTextViewText(R.id.w_r_sub, sub)
            v.setTextColor(R.id.w_r_sub, s.onVariant)
        }
        if (amount.isNullOrEmpty()) v.setViewVisibility(R.id.w_r_amt, View.GONE) else {
            v.setTextViewText(R.id.w_r_amt, amount)
            v.setTextColor(R.id.w_r_amt, amountColor)
        }
        if (tap != null) v.setOnClickPendingIntent(R.id.w_r, tap)
        return v
    }

    /** Legend line: dot, label, optional value. */
    fun legend(color: Int, label: String, value: String?, valueColor: Int = s.onSurface): RemoteViews {
        val v = rv(R.layout.w_vline)
        tint(v, R.id.w_v_dot, color)
        v.setTextViewText(R.id.w_v_label, label)
        v.setTextColor(R.id.w_v_label, s.onVariant)
        if (value.isNullOrEmpty()) v.setViewVisibility(R.id.w_v_value, View.GONE) else {
            v.setTextViewText(R.id.w_v_value, value)
            v.setTextColor(R.id.w_v_value, valueColor)
        }
        return v
    }

    fun imageWrap(bitmap: Bitmap): RemoteViews {
        val v = rv(R.layout.w_image_wrap)
        v.setImageViewBitmap(R.id.w_img, bitmap)
        return v
    }

    fun box(layout: Int): RemoteViews = rv(layout)

    /** Rows that fit the space left, [rowDp] each, at most [max], at least 1. */
    fun fit(max: Int, reservedDp: Float, rowDp: Float): Int {
        val avail = contentH - headerDp - 6f - reservedDp
        return ((avail + 2f) / (rowDp * fs.coerceAtMost(1.6f)).coerceAtLeast(rowDp)).toInt().coerceIn(1, maxOf(1, max))
    }

    // ---- dates ---------------------------------------------------------------------

    private val utc = TimeZone.getTimeZone("UTC")

    fun fmtDay(epochDay: Int, pattern: String): String = try {
        SimpleDateFormat(pattern, money.locale).apply { timeZone = utc }.format(Date(Days.dayMillis(epochDay)))
    } catch (_: Throwable) { "" }

    /** "Today", "Yesterday" or "Fri 5 Dec". */
    fun dayLabel(epochDay: Int): String {
        val d = epochDay - Days.epochDay()
        return when (d) {
            0 -> str["today"]
            -1 -> str["yesterday"]
            else -> fmtDay(epochDay, "EEE d MMM")
        }
    }

    val locale: Locale get() = money.locale
}
