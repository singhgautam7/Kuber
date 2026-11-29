package com.grs.kuber.widgets

import android.widget.RemoteViews
import com.grs.kuber.R
import org.json.JSONArray
import org.json.JSONObject

/**
 * One renderer per [WidgetKind] (handoff Part F, boards F1 to F10). Each takes
 * a [Ui] already sized for one layout step and returns the finished RemoteViews.
 * W2 adds its kinds to [render]; nothing else needs to change.
 */
object WidgetRenderers {

    fun render(ui: Ui): RemoteViews = try {
        when (ui.kind) {
            WidgetKind.NET -> net(ui)
            WidgetKind.ACCOUNT -> account(ui)
            WidgetKind.SMS -> sms(ui)
            WidgetKind.EVENTS -> events(ui)
            WidgetKind.RECENT -> recent(ui)
            WidgetKind.QUICK -> quick(ui)
            WidgetKind.TRENDS -> trends(ui)
            WidgetKind.DONUT -> donut(ui)
            WidgetKind.BUDGET -> budget(ui)
            WidgetKind.NOTES -> notes(ui)
            WidgetKind.ASK -> ask(ui)
            WidgetKind.VOICE -> voice(ui)
            WidgetKind.QUICK_ADD -> quickAdd(ui)
            WidgetKind.TODAY -> today(ui)
            WidgetKind.LEDGER -> ledger(ui)
            WidgetKind.CALENDAR -> calendar(ui)
        }
    } catch (t: Throwable) {
        // A bad payload must never leave the widget blank: show the can't-load state.
        android.util.Log.w("KuberWidgets", "render ${ui.kind} failed", t)
        errorFrame(ui, headerIcon(ui.kind), "")
    }

    // ---- shared bits ---------------------------------------------------------------

    private fun headerIcon(k: WidgetKind): Int = when (k) {
        WidgetKind.NET, WidgetKind.ACCOUNT -> R.drawable.ic_w_wallet
        WidgetKind.SMS -> R.drawable.ic_widget_sms
        WidgetKind.EVENTS -> R.drawable.ic_w_event
        WidgetKind.RECENT -> R.drawable.ic_w_receipt_long
        WidgetKind.QUICK -> R.drawable.ic_w_add
        WidgetKind.TRENDS -> R.drawable.ic_widget_trending_up
        WidgetKind.DONUT -> R.drawable.ic_w_donut_large
        WidgetKind.BUDGET -> R.drawable.ic_w_pie_chart
        WidgetKind.NOTES -> R.drawable.ic_w_sticky_note
        WidgetKind.ASK -> R.drawable.ic_w_auto_awesome
        WidgetKind.VOICE -> R.drawable.ic_w_mic
        WidgetKind.QUICK_ADD -> R.drawable.ic_w_add
        WidgetKind.TODAY -> R.drawable.ic_w_today
        WidgetKind.LEDGER -> R.drawable.ic_widget_swap
        WidgetKind.CALENDAR -> R.drawable.ic_widget_calendar
    }

    /** The shell with its header (the header stays so the widget is recognisable). */
    private fun frame(ui: Ui, tap: android.app.PendingIntent?, icon: Int, text: String, slot: RemoteViews? = null): RemoteViews {
        val r = ui.shell(tap)
        ui.content(r, ui.header(icon, text, slot))
        return r
    }

    private fun errorFrame(ui: Ui, icon: Int, text: String): RemoteViews {
        val r = ui.shell(null)
        if (!(ui.rows == 1 && ui.cols == 1)) ui.content(r, ui.header(icon, text))
        ui.content(r, ui.errorState())
        return r
    }

    /** The payload, or null when absent or flagged as an error. */
    private fun data(ui: Ui, key: String): JSONObject? =
        WidgetData.json(ui.prefs, key)?.takeIf { it.optString("state") != "error" }

    private fun JSONObject.list(k: String): List<JSONObject> {
        val a: JSONArray = optJSONArray(k) ?: return emptyList()
        return (0 until a.length()).mapNotNull { a.optJSONObject(it) }
    }

    private fun emptyFrame(ui: Ui, tap: android.app.PendingIntent?, icon: Int, text: String, stateIcon: Int, line: String, action: RemoteViews?): RemoteViews {
        val r = frame(ui, tap, icon, text)
        ui.content(r, ui.state(stateIcon, line, action))
        return r
    }

    // ---- Monthly net (F1) ----------------------------------------------------------

    private fun net(ui: Ui): RemoteViews {
        val week = ui.cfg.period == "week"
        val today = Days.epochDay()
        val name = { p: String -> ui.fmtDay(today, p) }
        val short = (ui.rows == 1 && ui.cols == 2) || (ui.big && ui.cols == 2)
        val titleText = if (week) ui.str["netWeek"] else ui.str.fmt("netTitle", "month" to name(if (short) "MMM" else "MMMM"))
        val icon = R.drawable.ic_w_wallet
        val tap = ui.link("home", "root")
        val ser = Series.parse(ui.prefs) ?: return errorFrame(ui, icon, titleText)
        val from = if (week) Days.weekStart() else Days.monthStart()
        val inc = ser.sum(from, today, ser::income)
        val exp = ser.sum(from, today, ser::expense)
        val n = ser.sum(from, today) { ser.count(it).toDouble() }
        if (n == 0.0) {
            return emptyFrame(ui, tap, icon, titleText, R.drawable.ic_widget_trending_up, ui.str["netEmpty"],
                ui.stateAction(R.drawable.ic_w_add, ui.str["add"], ui.link("add-transaction", "add")))
        }
        val net = inc - exp
        val vSp = when {
            ui.rows == 1 -> if (ui.big) 16f else 22f
            // A 2x2 taller than the design's 180 dp uses the 4x2 size (headlineMedium).
            ui.cols == 2 -> if (ui.big) 16f else if (ui.contentH >= 170f) 28f else 24f
            else -> if (ui.big) 22f else 28f
        }
        val color = if (ui.hide) ui.s.onSurface else if (net >= 0) ui.s.income else ui.s.expense
        val value = ui.title(ui.amt(ui.money.signed(net)), color, vSp)
        val r = ui.shell(tap)
        if (ui.rows == 1) {
            ui.flex(r)
            if (!ui.big) ui.content(r, ui.header(icon, titleText))
            ui.content(r, value)
            ui.flex(r)
            return r
        }
        ui.content(r, ui.header(icon, titleText))
        ui.flex(r)
        ui.content(r, value)
        if (ui.cols == 4 && !ui.big) {
            ui.spacer(r, 8)
            val w = ui.px(ui.contentW)
            val share = if (inc + exp <= 0) 0.5 else inc / (inc + exp)
            ui.content(r, ui.imageWrap(Charts.split(share, w, ui.px(6f), ui.s.income, ui.s.expense)))
            ui.spacer(r, 8)
        } else ui.spacer(r, 8)
        if (!(ui.big && ui.cols == 2)) {
            ui.content(r, ui.legend(ui.s.income, ui.str["income"], ui.amt(ui.money.format(inc))))
            ui.content(r, ui.legend(ui.s.expense, ui.str["expense"], ui.amt(ui.money.format(exp))))
        }
        return r
    }

    // ---- Account balance (F2) ------------------------------------------------------

    private fun account(ui: Ui): RemoteViews {
        val tapHome = ui.link("more/accounts", "root")
        val title = ui.str["acctTitle"]
        val removed = { ui.emptyAccount(title) }
        val index = WidgetData.json(ui.prefs, "acct_index")
        val ids = index?.optJSONArray("ids")
        // Pinned without the settings step: show the first account instead of "removed".
        // No index yet (the app has not synced since install): can't load, not "removed".
        if (ids == null && ui.cfg.accountId == null) return errorFrame(ui, R.drawable.ic_w_wallet, title)
        val accId = ui.cfg.accountId ?: ids?.optString(0)?.takeIf { it.isNotEmpty() } ?: return removed()
        if (index != null && ids != null) {
            val present = (0 until ids.length()).any { ids.optString(it) == accId }
            if (!present) return removed()
        }
        val d = WidgetData.json(ui.prefs, "acct_$accId")
        if (d == null || d.optString("state") == "error") return errorFrame(ui, R.drawable.ic_w_wallet, title)
        val name = d.optString("name")
        val neg = d.optBoolean("neg")
        val credit = d.optString("kind") == "credit"
        val icon = if (credit) R.drawable.ic_w_credit_card else R.drawable.ic_w_wallet
        val tap = ui.link("more/accounts?viewId=$accId", "acct")
        val balance = (if (neg) "−" else "") + d.optString("balanceS")
        val vColor = if (neg && !ui.hide) ui.s.expense else ui.s.onSurface
        val value = { sp: Float -> ui.title(ui.amt(balance), vColor, sp) }
        val r = ui.shell(tap)
        if (ui.rows == 1) {
            ui.flex(r)
            if (!ui.big) ui.content(r, ui.header(icon, name))
            ui.content(r, value(if (ui.big) 16f else 22f))
            ui.flex(r)
            return r
        }
        val accent = d.optString("color").takeIf { it.isNotEmpty() }?.let { runCatching { android.graphics.Color.parseColor(it) }.getOrNull() } ?: ui.s.primary
        val top = ui.box(R.layout.w_hbox_wrap)
        top.addView(R.id.w_box, ui.tile(icon, accent, ui.tone(accent)))
        val last4 = d.optString("last4")
        if (!ui.big && last4.isNotEmpty()) top.addView(R.id.w_box, ui.styled(R.layout.w_link_end, "••$last4", ui.s.onVariant, 12f))
        ui.content(r, top)
        ui.flex(r)
        ui.content(r, ui.body(name))
        ui.content(r, value(if (ui.big) 22f else if (ui.contentH >= 170f) 28f else 24f))
        if (!ui.big) {
            val sub = if (credit && !ui.hide && d.optString("limitS").isNotEmpty())
                ui.str.fmt("owedLimit", "amount" to d.optString("limitS")) else d.optString("typeS")
            // Red only for what is owed on a credit card / overdraft (design), not a cash account below zero.
            ui.content(r, ui.body(sub, if (neg && !ui.hide && d.optString("kind") != "account") ui.s.expense else ui.s.onVariant))
        }
        return r
    }

    /** "This account was removed" + Pick one (opens this widget's settings). */
    private fun Ui.emptyAccount(title: String): RemoteViews {
        val r = frame(this, settings(), R.drawable.ic_w_wallet, title)
        content(r, state(R.drawable.ic_w_wallet, str["acctRemoved"],
            stateAction(R.drawable.ic_widget_swap, str["pickOne"], settings())))
        return r
    }

    // ---- SMS badge (F3) ------------------------------------------------------------

    private fun sms(ui: Ui): RemoteViews {
        val tap = ui.link("more/sms-import", "root")
        val d = data(ui, "sms_badge") ?: return smsError(ui)
        val n = d.optInt("count")
        if (ui.cols == 1) {
            val r = ui.shell(tap)
            val v = ui.rv(R.layout.w_sms_icon)
            v.setImageViewResource(R.id.w_sb_icon, R.drawable.ic_widget_sms)
            ui.tint(v, R.id.w_sb_icon, if (n > 0) ui.s.primary else ui.s.onVariant)
            if (n > 0) {
                ui.tint(v, R.id.w_sb_bg, ui.s.expense)
                v.setTextViewText(R.id.w_sb_count, if (n > 99) "99+" else n.toString())
                v.setTextColor(R.id.w_sb_count, ui.s.onPrimary)
            } else v.setViewVisibility(R.id.w_sb_badge, android.view.View.GONE)
            ui.content(r, v)
            return r
        }
        val r = ui.shell(tap)
        val line = ui.rv(R.layout.w_hbox)
        val tileBg = if (n > 0) ui.s.primaryContainer else ui.s.container
        val tileFg = if (n > 0) ui.s.onPrimaryContainer else ui.s.onVariant
        line.addView(R.id.w_box, ui.tile(if (n > 0) R.drawable.ic_widget_sms else R.drawable.ic_w_done_all, tileFg, tileBg, true))
        val col = ui.rv(R.layout.w_vbox_col)
        col.setViewPadding(R.id.w_box, ui.px(12f), 0, 0, 0)
        val head = if (n > 0) (if (ui.big) n.toString() else ui.str.fmt("smsToReview", "n" to n.toString()))
        else (if (ui.big) "✓" else ui.str["smsCaughtUp"])
        col.addView(R.id.w_box, ui.title(head, ui.s.onSurface, if (ui.big) 22f else 14f))
        if (!ui.big) col.addView(R.id.w_box, ui.body(if (n > 0) ui.str["smsBank"] else ui.str["smsNone"]))
        line.addView(R.id.w_box, col)
        ui.content(r, line)
        return r
    }

    private fun smsError(ui: Ui): RemoteViews {
        val r = ui.shell(null)
        if (ui.cols == 1) {
            val v = ui.rv(R.layout.w_sms_icon)
            v.setImageViewResource(R.id.w_sb_icon, R.drawable.ic_w_cloud_off)
            ui.tint(v, R.id.w_sb_icon, ui.s.onVariant)
            v.setViewVisibility(R.id.w_sb_badge, android.view.View.GONE)
            v.setOnClickPendingIntent(R.id.w_sb, ui.link("home", "retry"))
            ui.content(r, v)
        } else ui.content(r, ui.errorState())
        return r
    }

    // ---- Upcoming events (F4) ------------------------------------------------------

    private fun eventStyle(ui: Ui, type: String): Pair<Int, Int> = when (type) {
        "emi" -> R.drawable.ic_widget_bank to ui.s.primary
        "sip" -> R.drawable.ic_widget_trending_up to ui.s.income
        "ledger" -> R.drawable.ic_widget_swap to ui.s.warning
        "recurring" -> R.drawable.ic_widget_repeat to ui.s.onPrimaryContainer
        "creditCard" -> R.drawable.ic_w_credit_card to ui.s.expense
        else -> R.drawable.ic_w_notifications to ui.s.warning
    }

    private fun events(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_event
        val titleText = if (ui.big && ui.cols == 2) ui.str["eventsShort"] else ui.str["eventsTitle"]
        val tap = ui.link("more/upcoming-events", "root")
        val d = data(ui, "upcoming_events") ?: return errorFrame(ui, icon, titleText)
        val today = Days.epochDay()
        val list = d.list("events").filter { it.optInt("day") >= today }
        if (list.isEmpty()) {
            return emptyFrame(ui, tap, icon, titleText, R.drawable.ic_w_event, ui.str["eventsEmpty"],
                ui.stateAction(R.drawable.ic_w_add, if (ui.cols == 4) ui.str["addReminder"] else ui.str["add"], ui.link("reminders/edit", "add")))
        }
        val total = maxOf(d.optInt("total"), list.size)
        if (ui.cols == 2) {
            val e = list[0]
            val (ic, col) = eventStyle(ui, e.optString("type"))
            val r = frame(ui, ui.link(e.optString("path", "more/upcoming-events"), "e0"), icon, titleText)
            ui.flex(r)
            ui.content(r, ui.tile(ic, col, ui.tone(col)))
            ui.spacer(r, 4)
            ui.content(r, ui.title(e.optString("title")))
            val amt = e.optString("amountS")
            val sub = ui.dayLabel(e.optInt("day")) + if (!ui.big && amt.isNotEmpty()) " · " + ui.amt(amt) else ""
            ui.content(r, ui.body(sub))
            if (!ui.big && total > 1) ui.content(r, ui.linkInline(ui.str.fmt("more", "n" to (total - 1).toString()), tap))
            return r
        }
        val slot = if (ui.cols == 4 && !ui.big) ui.linkInline(ui.str["viewAll"], tap) else null
        val r = frame(ui, tap, icon, titleText, slot)
        ui.spacer(r, 4)
        val n = ui.fit(list.size, 0f, if (ui.big) 30f else 40f)
        val box = ui.rv(R.layout.w_vbox)
        for (e in list.take(n)) {
            val (ic, col) = eventStyle(ui, e.optString("type"))
            val amt = e.optString("amountS")
            box.addView(R.id.w_box, ui.row(
                ic, col, ui.tone(col), e.optString("title"),
                if (ui.big) null else ui.dayLabel(e.optInt("day")),
                if (amt.isEmpty()) null else ui.amt(amt), ui.s.onSurface,
                ui.link(e.optString("path", "more/upcoming-events"), "e${e.optInt("day")}${e.optString("title").hashCode()}"),
            ))
        }
        ui.content(r, box)
        return r
    }

    // ---- Recent transactions (F5) --------------------------------------------------

    private fun parseColor(hex: String, fallback: Int): Int =
        hex.takeIf { it.isNotEmpty() }?.let { runCatching { android.graphics.Color.parseColor(it) }.getOrNull() } ?: fallback

    private fun recent(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_receipt_long
        val tap = ui.link("history", "root")
        val d = data(ui, "recent_transactions") ?: return errorFrame(ui, icon, ui.str["recentTitle"])
        val list = d.list("txns")
        if (list.isEmpty()) {
            return emptyFrame(ui, tap, icon, ui.str["recentTitle"], R.drawable.ic_w_receipt_long, ui.str["recentEmpty"],
                ui.stateAction(R.drawable.ic_w_add, ui.str["addTxn"], ui.link("add-transaction", "add")))
        }
        val slot = if (!ui.big) ui.linkInline(ui.str["viewAll"], tap) else null
        val r = frame(ui, tap, icon, ui.str["recentTitle"], slot)
        ui.spacer(r, 4)
        val n = ui.fit(list.size, 0f, if (ui.big) 30f else 40f)
        val box = ui.rv(R.layout.w_vbox)
        for ((i, t) in list.take(n).withIndex()) {
            val col = parseColor(t.optString("color"), ui.s.primary)
            val income = t.optString("sign") == "income"
            val amount = ui.amt((if (income) "+" else "−") + t.optString("amountS"))
            val account = t.optString("account")
            val day = ui.dayLabel(t.optInt("day"))
            val sub = if (account.isEmpty()) day else "$account · $day"
            box.addView(R.id.w_box, ui.row(
                icon, col, ui.tone(col), t.optString("name"), if (ui.big) null else sub, amount,
                if (ui.hide) ui.s.onSurface else ui.signColor(t.optString("sign")),
                ui.link(t.optString("path", "history"), "t$i"),
            ))
        }
        ui.content(r, box)
        return r
    }

    // ---- Quick actions (F6) --------------------------------------------------------

    private class Btn(val icon: Int, val labelKey: String, val path: String)

    private val buttons: Map<String, Btn> = mapOf(
        "add" to Btn(R.drawable.ic_w_add, "qaAdd", "add-transaction"),
        "voice" to Btn(R.drawable.ic_w_mic, "qaVoice", "quick-add?voice=1"),
        "recurring" to Btn(R.drawable.ic_widget_repeat, "qaRecurring", "recurring/add"),
        "loan" to Btn(R.drawable.ic_widget_bank, "qaLoan", "loans/add"),
        "invest" to Btn(R.drawable.ic_widget_trending_up, "qaInvest", "investments/add"),
        "lend" to Btn(R.drawable.ic_widget_swap, "qaLend", "ledger/add"),
        "ask" to Btn(R.drawable.ic_w_auto_awesome, "qaAsk", "more/ask-kuber"),
        "calc" to Btn(R.drawable.ic_widget_calculator, "qaCalc", "more/tools"),
        "notes" to Btn(R.drawable.ic_widget_note, "qaNotes", "more/notes"),
        "sms" to Btn(R.drawable.ic_widget_sms, "qaSms", "more/sms-import"),
    )

    private fun quick(ui: Ui): RemoteViews {
        val ids = ui.cfg.buttons.filter { it in buttons }.take(WidgetConfig.MAX_BUTTONS)
        // 4x1 and 2x2 show four, 4x2 up to eight.
        val perRow = if (ui.cols == 2) 2 else 4
        val avail = ui.contentH
        // One row: 40 dp circles, else 44 (qBtn). A label needs 4 + 15 dp more per row.
        val circle = if (ui.rows == 1) 40f else 44f
        // Rows that fit at all (a 2x1 cell gets one row of two, never a clipped grid).
        val fitRows = ((avail + 8f) / (circle + 8f)).toInt().coerceAtLeast(1)
        val shown = (if (ui.cols == 4 && ui.rows >= 2) ids else ids.take(4)).take(fitRows * perRow)
        val rowsN = (shown.size + perRow - 1) / perRow
        val labels = !ui.big && avail >= rowsN * (circle + 4f + 15f * ui.fs) + (rowsN - 1) * 8f
        val r = ui.shell(null)
        ui.flex(r)
        for (rowIdx in 0 until rowsN) {
            if (rowIdx > 0) ui.spacer(r, 8)
            val line = ui.rv(R.layout.w_hbox_wrap)
            for (id in shown.drop(rowIdx * perRow).take(perRow)) {
                val b = buttons.getValue(id)
                val v = ui.rv(if (ui.rows == 1) R.layout.w_qbtn_s else R.layout.w_qbtn)
                val voice = id == "voice"
                // Voice is primary, as on the Voice add widget: in Kuber's palette primaryContainer is
                // paler than secondaryContainer, so the design's pc mic read as disabled (decision 38).
                ui.tint(v, R.id.w_q_bg, if (voice) ui.s.primary else ui.s.secondaryContainer)
                v.setImageViewResource(R.id.w_q_icon, b.icon)
                ui.tint(v, R.id.w_q_icon, if (voice) ui.s.onPrimary else ui.s.onSecondaryContainer)
                val label = ui.str[b.labelKey]
                if (labels) {
                    v.setTextViewText(R.id.w_q_label, label)
                    v.setTextColor(R.id.w_q_label, ui.s.onSurface)
                } else v.setViewVisibility(R.id.w_q_label, android.view.View.GONE)
                v.setContentDescription(R.id.w_q, label)
                v.setOnClickPendingIntent(R.id.w_q, ui.link(b.path, "q$id"))
                line.addView(R.id.w_box, v)
            }
            ui.content(r, line)
        }
        ui.flex(r)
        return r
    }

    // ---- Trends (F7) ---------------------------------------------------------------

    private fun trends(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_widget_trending_up
        val titleText = if (ui.cols == 2) ui.str["trendShort"] else ui.str["trendTitle"]
        val tap = ui.link("analytics", "root")
        val live = WidgetData.prefs(ui.ctx).getString(WidgetConfig.rangeKey(ui.id), null)
        val range = live?.takeIf { it in WidgetConfig.RANGES } ?: ui.cfg.range
        val sel = WidgetConfig.RANGES.indexOf(range)
        val slot = if (ui.cols == 4 && !ui.big) ui.chips(sel, WidgetConfig.RANGES.map { ui.rangeIntent(it) }) else null
        val ser = Series.parse(ui.prefs) ?: return errorFrame(ui, icon, titleText)
        val today = Days.epochDay()
        val vals: List<Double>
        val labels: List<String>
        val subtitle: String
        val count: Int
        when (range) {
            "4W" -> {
                vals = (0 until 4).map { w -> ser.sum(today - 27 + w * 7, today - 21 + w * 7, ser::expense) }
                labels = (1..4).map { "W$it" }
                subtitle = ui.str["last4w"]
                count = ser.sum(today - 27, today) { ser.count(it).toDouble() }.toInt()
            }
            "6M" -> {
                val m = Days.monthOf()
                vals = (0 until 6).map { ser.monthExpense(m - 5 + it) }
                labels = (0 until 6).map { monthLabel(ui, m - 5 + it) }
                subtitle = ui.str["last6m"]
                count = (0 until 6).sumOf { ser.monthCount(m - 5 + it) }
            }
            else -> {
                vals = (0 until 7).map { ser.expense(today - 6 + it) }
                labels = (0 until 7).map { ui.fmtDay(today - 6 + it, "EEEEE") }
                subtitle = ui.str["last7"]
                count = ser.sum(today - 6, today) { ser.count(it).toDouble() }.toInt()
            }
        }
        if (count == 0) {
            return emptyFrame(ui, tap, icon, titleText, R.drawable.ic_widget_trending_up, ui.str["trendEmpty"],
                ui.stateAction(R.drawable.ic_w_add, if (ui.cols == 4) ui.str["addTxn"] else ui.str["add"], ui.link("add-transaction", "add")))
        }
        val total = vals.sum()
        val r = frame(ui, tap, icon, titleText, slot)
        ui.spacer(r, 8)
        val sp = if (ui.big) 16f else if (ui.cols == 2) 22f else 24f
        val head = ui.rv(R.layout.w_hbox_wrap)
        head.addView(R.id.w_box, ui.styled(R.layout.w_text_m, ui.amt(ui.money.format(total)), ui.s.onSurface, sp))
        ui.content(r, head)
        if (ui.cols == 4 && !ui.big) ui.content(r, ui.body(subtitle))
        ui.flex(r)
        val withLabels = ui.rows >= 3 && !ui.big
        // The bars take what is left of the height.
        val used = ui.headerDp + 6f + (if (ui.big) 20f else 30f) + (if (ui.cols == 4 && !ui.big) 16f else 0f) +
            (if (withLabels) 20f else 0f) + 8f
        val barH = (ui.contentH - used).coerceIn(24f, 140f)
        ui.content(r, ui.imageWrap(Charts.bars(vals, vals.size - 1, ui.px(ui.contentW), ui.px(barH), ui.s.primary,
            ColorUtilsAlpha.over(ui.s.primary, ui.s.surface, 0.32f), ui.px(6f).toFloat())))
        if (withLabels) {
            val line = ui.rv(R.layout.w_hbox_wrap)
            for (l in labels) line.addView(R.id.w_box, ui.styled(R.layout.w_text_w1, l, ui.s.onVariant, 11f))
            ui.spacer(r, 4)
            ui.content(r, line)
        }
        return r
    }

    private fun monthLabel(ui: Ui, month: Int): String {
        // First day of that month, formatted in the app locale.
        val c = java.util.Calendar.getInstance()
        c.set(month / 12, month % 12, 1, 12, 0, 0)
        return ui.fmtDay(Days.epochDay(c.timeInMillis), "MMM")
    }

    // ---- Category donut (F8) -------------------------------------------------------

    private fun donut(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_donut_large
        val tap = ui.link("analytics?section=categories", "root")
        val d = data(ui, "category_donut") ?: return errorFrame(ui, icon, "")
        val titleText = ui.str.fmt("donutTitle", "month" to d.optString("monthName"))
        if (d.optString("state") == "empty") {
            return emptyFrame(ui, tap, icon, titleText, R.drawable.ic_w_donut_large, ui.str["donutEmpty"],
                ui.stateAction(R.drawable.ic_w_add, ui.str["add"], ui.link("add-transaction", "add")))
        }
        val cats = d.list("cats")
        val r = frame(ui, tap, icon, titleText)
        ui.spacer(r, 8)
        val size = if (ui.cols == 2) (if (ui.big) 96f else 112f) else 124f
        val dia = minOf(size, ui.contentH - ui.headerDp - 14f).coerceAtLeast(48f)
        val bmp = Charts.donut(
            cats.map { it.optDouble("frac") },
            cats.map { parseColor(it.optString("color"), ui.s.outline) },
            ui.px(dia), ui.px(14f * dia / size).toFloat(), ui.s.container,
        )
        val dn = ui.rv(R.layout.w_donut)
        dn.setImageViewBitmap(R.id.w_img, bmp)
        if (ui.cols == 2 && ui.big) dn.setViewVisibility(R.id.w_d_center, android.view.View.GONE) else {
            dn.setTextViewText(R.id.w_d_center, ui.amt(d.optString("totalCompactS")))
            dn.setTextColor(R.id.w_d_center, ui.s.onSurface)
            dn.setTextViewTextSize(R.id.w_d_center, android.util.TypedValue.COMPLEX_UNIT_SP, if (ui.big) 11f else 14f)
        }
        val line = ui.rv(R.layout.w_hbox)
        line.addView(R.id.w_box, dn)
        if (ui.cols == 4) {
            val col = ui.rv(R.layout.w_vbox_col)
            for (c in cats.take(if (ui.big) 2 else 4)) {
                col.addView(R.id.w_box, ui.legend(
                    parseColor(c.optString("color"), ui.s.outline), c.optString("name"), "${c.optInt("pct")} %",
                ))
            }
            line.addView(R.id.w_box, col)
        }
        ui.content(r, line)
        return r
    }

    // ---- Budget status (F9) --------------------------------------------------------

    private fun statusColor(ui: Ui, status: String) = when (status) {
        "over" -> ui.s.expense
        "near" -> ui.s.warning
        else -> ui.s.primary
    }

    private fun budget(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_pie_chart
        val tap = ui.link("more/budgets", "root")
        val d = data(ui, "budget_status") ?: return errorFrame(ui, icon, "")
        val titleText = ui.str.fmt("budgetTitle", "month" to d.optString("monthName"))
        val list = d.list("budgets")
        if (list.isEmpty()) {
            return emptyFrame(ui, tap, icon, titleText, R.drawable.ic_w_pie_chart, ui.str["budgetEmpty"],
                ui.stateAction(R.drawable.ic_w_add, ui.str["addBudget"], ui.link("more/budgets", "add")))
        }
        val total = maxOf(d.optInt("total"), list.size)
        val r = frame(ui, tap, icon, titleText)
        if (ui.cols == 2) {
            val b = list.maxByOrNull { it.optInt("pct") } ?: list[0]
            val pct = b.optInt("pct")
            val col = statusColor(ui, b.optString("status"))
            val dia = if (ui.big) 56f else 72f
            // Ring, name and "+n more" centred as one block (design), the ring at its own size.
            ui.flex(r)
            val center = ui.rv(R.layout.w_donut)
            center.setImageViewBitmap(R.id.w_img, Charts.ring(pct / 100.0, ui.px(dia), ui.px(6f).toFloat(), col, ui.s.container))
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                center.setViewLayoutHeight(R.id.w_d, dia, android.util.TypedValue.COMPLEX_UNIT_DIP)
            }
            center.setTextViewText(R.id.w_d_center, "$pct%")
            center.setTextColor(R.id.w_d_center, if (b.optString("status") == "over") ui.s.expense else ui.s.onSurface)
            center.setTextViewTextSize(R.id.w_d_center, android.util.TypedValue.COMPLEX_UNIT_SP, 12f)
            val line = ui.rv(R.layout.w_hbox_wrap)
            line.addView(R.id.w_box, center)
            ui.content(r, line)
            ui.spacer(r, 4)
            val name = ui.title(b.optString("name"))
            name.setInt(R.id.w_t, "setGravity", android.view.Gravity.CENTER_HORIZONTAL)
            ui.content(r, name)
            if (!ui.big && total > 1) {
                val more = ui.styled(R.layout.w_link_end, ui.str.fmt("more", "n" to (total - 1).toString()), ui.s.primary, 12f)
                more.setInt(R.id.w_t, "setGravity", android.view.Gravity.CENTER_HORIZONTAL)
                more.setOnClickPendingIntent(R.id.w_t, tap)
                ui.content(r, more)
            }
            ui.flex(r)
            return r
        }
        ui.spacer(r, 8)
        // As many rows as fit above the "+n more" line (design: 2 at 4x2, 3 at 4x3; taller cells get more).
        val n = ui.fit(list.size, 18f, if (ui.big) 36f else if (ui.rows == 2) 38f else 42f)
        val box = ui.rv(R.layout.w_vbox)
        for ((i, b) in list.take(n.coerceAtLeast(1)).withIndex()) {
            val row = ui.rv(R.layout.w_budget_row)
            row.setTextViewText(R.id.w_b_name, b.optString("name"))
            row.setTextColor(R.id.w_b_name, ui.s.onSurface)
            val over = b.optString("status") == "over"
            val value = if (ui.hide) "${b.optInt("pct")} %" else b.optString("spentS") + " / " + b.optString("limitS")
            row.setTextViewText(R.id.w_b_value, value)
            row.setTextColor(R.id.w_b_value, if (over) ui.s.expense else ui.s.onVariant)
            row.setImageViewBitmap(R.id.w_b_bar, Charts.bar(
                b.optInt("pct") / 100.0, ui.px(ui.contentW), ui.px(6f), statusColor(ui, b.optString("status")), ui.s.container))
            val gap = ui.px(if (ui.rows == 2) 4f else 6f)
            row.setViewPadding(R.id.w_b, 0, gap, 0, gap)
            row.setOnClickPendingIntent(R.id.w_b, ui.link(b.optString("path", "more/budgets"), "b$i"))
            box.addView(R.id.w_box, row)
        }
        ui.content(r, box)
        val more = total - n.coerceAtLeast(1)
        if (more > 0) ui.content(r, ui.linkEnd(ui.str.fmt("more", "n" to more.toString()), tap))
        return r
    }

    // ---- Notes (F10) ---------------------------------------------------------------

    private fun notes(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_sticky_note
        val tap = ui.link("more/notes", "root")
        val slot = ui.pill(R.drawable.ic_w_add, if (ui.cols == 4 && !ui.big) ui.str["addNote"] else null, true, ui.link("notes/new", "add"))
        val d = data(ui, "notes") ?: return errorFrame(ui, icon, ui.str["notesTitle"])
        val list = d.list("notes")
        if (list.isEmpty()) {
            val r = frame(ui, tap, icon, ui.str["notesTitle"], slot)
            ui.content(r, ui.state(R.drawable.ic_w_sticky_note, ui.str["notesEmpty"], null))
            return r
        }
        val r = frame(ui, tap, icon, ui.str["notesTitle"], slot)
        ui.spacer(r, 8)
        val sideBySide = ui.cols == 4 && ui.rows == 2
        val n = when {
            ui.big -> 1
            ui.cols == 2 -> 1
            sideBySide -> 2
            // Stacked cards (60 dp each with the gap) as many as fit above "View all notes".
            else -> ui.fit(list.size, 20f, 60f)
        }
        val box = ui.rv(if (sideBySide || ui.cols == 2) R.layout.w_hbox else R.layout.w_vbox)
        for ((i, note) in list.take(n).withIndex()) {
            val c = ui.rv(if (sideBySide || ui.cols == 2) R.layout.w_note_h else R.layout.w_note_v)
            ui.tint(c, R.id.w_n_bg, ui.s.container)
            c.setTextViewText(R.id.w_n_title, note.optString("title"))
            c.setTextColor(R.id.w_n_title, ui.s.onSurface)
            if (ui.big) c.setViewVisibility(R.id.w_n_body, android.view.View.GONE) else {
                c.setTextViewText(R.id.w_n_body, note.optString("preview"))
                c.setTextColor(R.id.w_n_body, ui.s.onVariant)
            }
            c.setOnClickPendingIntent(R.id.w_n, ui.link(note.optString("path", "more/notes"), "n$i"))
            box.addView(R.id.w_box, c)
        }
        ui.content(r, box)
        if (ui.rows >= 3) ui.content(r, ui.linkEnd(ui.str["viewAllNotes"], tap))
        return r
    }

    // ---- Ask Kuber bar (F11) -------------------------------------------------------

    private fun ask(ui: Ui): RemoteViews {
        // focus=1 asks Ask Kuber to open with the keyboard up (no mic on the bar).
        val r = ui.shell(ui.link("more/ask-kuber?focus=1", "root"), ui.s.container, pill = true)
        val hint = ui.str["askHint"]
        r.setContentDescription(R.id.w_root, hint)
        // The bar's content row is horizontal: 40 dp circle, 12 dp, bodyLarge hint on one line.
        ui.content(r, ui.tile(R.drawable.ic_w_auto_awesome, ui.s.onPrimaryContainer, ui.s.primaryContainer, true))
        val col = ui.rv(R.layout.w_vbox_col)
        col.setViewPadding(R.id.w_box, ui.px(12f), 0, 0, 0)
        col.addView(R.id.w_box, ui.body(hint, ui.s.onVariant, 16f))
        ui.content(r, col)
        return r
    }

    // ---- Voice add (F12) and Quick add (F13) ---------------------------------------

    private fun voice(ui: Ui): RemoteViews {
        val r = ui.shell(ui.link("quick-add?voice=1", "root"), ui.s.primaryContainer)
        r.setContentDescription(R.id.w_root, ui.str["nameVoice"])
        val box = ui.rv(R.layout.w_center)
        box.addView(R.id.w_box, ui.tile48(R.drawable.ic_w_mic, ui.s.onPrimary, ui.s.primary))
        ui.content(r, box)
        return r
    }

    private fun quickAdd(ui: Ui): RemoteViews {
        val r = ui.shell(ui.link("add-transaction", "root"))
        r.setContentDescription(R.id.w_root, ui.str["nameQadd"])
        val box = ui.rv(R.layout.w_center)
        box.addView(R.id.w_box, ui.tile48(R.drawable.ic_w_add, ui.s.onSecondaryContainer, ui.s.secondaryContainer, squircle = true))
        ui.content(r, box)
        return r
    }

    // ---- Today's spending (F14) ----------------------------------------------------

    private fun today(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_w_today
        val titleText = if (ui.big) ui.str["today"] else ui.str["todayTitle"]
        val day = Days.epochDay()
        val tap = ui.link("history?date=${ui.fmtDay(day, "yyyy-MM-dd")}", "root")
        val ser = Series.parse(ui.prefs) ?: return if (ui.rows == 1) {
            ui.shell(null).also { ui.content(it, ui.errorState()) }
        } else errorFrame(ui, icon, titleText)
        val spent = ser.expense(day)
        val none = spent <= 0.0
        val week = ser.sum(Days.weekStart(), day, ser::expense)
        val valueText = ui.amt(ui.money.format(spent))
        val sp = if (ui.rows == 1) (if (ui.big) 16f else 22f) else (if (ui.big) 22f else 28f)
        val value = ui.title(valueText, ui.s.onSurface, sp)
        val weekLine = ui.body(
            if (none) ui.str["todayNothing"] else ui.str.fmt("todayWeek", "amount" to ui.amt(ui.money.format(week))),
        )
        val r = ui.shell(tap)
        r.setContentDescription(R.id.w_root, "$titleText $valueText")
        if (ui.rows == 1) {
            ui.flex(r)
            if (!ui.big) ui.content(r, ui.header(icon, titleText, compact = true))
            ui.content(r, value)
            // The week line only when the cell is tall enough for header, value and line.
            if (!ui.big && ui.contentH >= ui.headerCompactDp + 42f) ui.content(r, weekLine)
            ui.flex(r)
            return r
        }
        ui.content(r, ui.header(icon, titleText))
        ui.flex(r)
        ui.content(r, value)
        if (!ui.big) ui.content(r, weekLine)
        // Budget left: weekly budgets only, and only while the stored week is this week.
        val b = data(ui, "today_budget")?.takeIf {
            it.optString("state") == "populated" && it.optInt("weekStart") == Days.weekStart()
        }
        if (b != null && !none && !ui.big) {
            ui.spacer(r, 8)
            ui.content(r, ui.imageWrap(Charts.bar(
                b.optDouble("frac"), ui.px(ui.contentW), ui.px(6f), statusColor(ui, b.optString("status")), ui.s.container)))
            ui.spacer(r, 4)
            ui.content(r, ui.body(ui.str.fmt("todayLeft", "amount" to ui.amt(b.optString("leftS")))))
        }
        return r
    }

    // ---- Lent and borrowed (F15) ---------------------------------------------------

    private fun ledger(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_widget_swap
        val titleText = ui.str["ledgerTitle"]
        val tap = ui.link("more/ledger", "root")
        val d = data(ui, "lent_borrowed") ?: return errorFrame(ui, icon, titleText)
        if (d.optString("state") == "empty") {
            return emptyFrame(ui, tap, icon, titleText, icon, ui.str["ledgerEmpty"],
                ui.stateAction(R.drawable.ic_w_add, ui.str["add"], ui.link("ledger/add", "add")))
        }
        val sp = if (ui.big) 16f else 22f
        val getColor = if (ui.hide) ui.s.onSurface else ui.s.income
        val oweColor = if (ui.hide) ui.s.onSurface else ui.s.expense
        val getV = ui.amt(d.optString("getS"))
        val oweV = ui.amt(d.optString("oweS"))
        val r = frame(ui, tap, icon, titleText)
        ui.flex(r)
        if (ui.cols == 2) {
            ui.content(r, ui.body(ui.str["ledgerGet"]))
            ui.content(r, ui.title(getV, getColor, sp))
            if (!ui.big) {
                ui.spacer(r, 8)
                ui.content(r, ui.body(ui.str["ledgerOwe"]))
                ui.content(r, ui.title(oweV, oweColor, sp))
            }
        } else {
            val line = ui.rv(R.layout.w_hbox_wrap)
            for ((label, value, color) in listOf(
                Triple(ui.str["ledgerGet"], getV, getColor), Triple(ui.str["ledgerOwe"], oweV, oweColor),
            )) {
                val col = ui.rv(R.layout.w_vbox_col)
                col.addView(R.id.w_box, ui.body(label))
                col.addView(R.id.w_box, ui.title(value, color, sp))
                line.addView(R.id.w_box, col)
            }
            ui.content(r, line)
        }
        ui.flex(r)
        val next = d.optJSONObject("next")
        if (next != null && !(ui.big && ui.cols == 2)) {
            val sb = StringBuilder(ui.str.fmt("ledgerNext", "name" to next.optString("name")))
            if (ui.cols == 4 && !ui.big) sb.append(" · ").append(ui.amt(next.optString("amountS")))
            sb.append(" · ").append(ui.fmtDay(next.optInt("day"), "d MMM"))
            ui.content(r, ui.divider())
            ui.spacer(r, 8)
            ui.content(r, ui.body(sb.toString()))
        }
        return r
    }

    // ---- Spending calendar (F16) ---------------------------------------------------

    private val heatAlpha = floatArrayOf(0.22f, 0.42f, 0.66f, 0.9f)

    private fun calendar(ui: Ui): RemoteViews {
        val icon = R.drawable.ic_widget_calendar
        val today = Days.epochDay()
        val monthName = ui.fmtDay(today, "MMMM")
        val ser = Series.parse(ui.prefs) ?: return errorFrame(ui, icon, monthName)
        val first = Days.monthStart()
        val dim = java.util.Calendar.getInstance().getActualMaximum(java.util.Calendar.DAY_OF_MONTH)
        val lead = Math.floorMod(first + 3, 7) // Monday first
        val weeks = (lead + dim + 6) / 7
        val spend = DoubleArray(dim) { if (first + it <= today) ser.expense(first + it) else 0.0 }
        val peak = spend.maxOrNull() ?: 0.0
        val total = spend.sum()
        val any = ser.sum(first, today) { ser.count(it).toDouble() } > 0.0
        // Rows share what is left under the header and the weekday letters.
        val weekdayDp = 15f * ui.fs.coerceAtMost(2f) + 10f
        val gridDp = ui.contentH - ui.headerDp - weekdayDp - (if (any) 0f else 18f)
        // The Less / More legend at 4x4, and on any cell tall enough that the rows would be capped anyway.
        val legend = !ui.big && any && (ui.rows >= 4 || gridDp / weeks > 40f)
        // Cells grow up to square (a day is contentW / 7 wide), never into tall pills.
        val rowDp = ((gridDp - (if (legend) 20f else 0f)) / weeks).coerceIn(14f, minOf(48f, ui.contentW / 7f))
        val numbers = !(ui.big && ui.rows == 3) && rowDp >= 18f

        val slot = ui.styled(R.layout.w_link, ui.amt(ui.money.format(total)), ui.s.onVariant, 12f)
        val r = frame(ui, ui.link("history", "root"), icon, monthName, slot)
        ui.spacer(r, 4)
        val wk = ui.rv(R.layout.w_hbox_wrap)
        val monday = Days.weekStart()
        for (i in 0..6) wk.addView(R.id.w_box, ui.styled(R.layout.w_text_w1, ui.fmtDay(monday + i, "EEEEE"), ui.s.onVariant, 11f))
        ui.content(r, wk)
        ui.spacer(r, 4)
        val grid = ui.rv(R.layout.w_vbox)
        for (w in 0 until weeks) {
            val row = ui.rv(R.layout.w_cal_row)
            if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.S) {
                row.setViewLayoutHeight(R.id.w_cr, rowDp, android.util.TypedValue.COMPLEX_UNIT_DIP)
            }
            for (c in 0..6) {
                val n = w * 7 + c - lead + 1
                if (n < 1 || n > dim) {
                    row.addView(R.id.w_cr, ui.rv(R.layout.w_cal_blank))
                    continue
                }
                val day = first + n - 1
                val v = spend[n - 1]
                val level = when {
                    !any || day > today || v <= 0.0 || peak <= 0.0 -> 0
                    v / peak <= 0.25 -> 1
                    v / peak <= 0.5 -> 2
                    v / peak <= 0.75 -> 3
                    else -> 4
                }
                val cell = ui.rv(R.layout.w_cal_cell)
                ui.tint(cell, R.id.w_cc_bg, if (level == 0) ui.s.container else ui.tone(ui.s.primary, heatAlpha[level - 1]))
                if (day == today) {
                    cell.setViewVisibility(R.id.w_cc_ring, android.view.View.VISIBLE)
                    ui.tint(cell, R.id.w_cc_ring, ui.s.primary)
                }
                if (numbers) {
                    cell.setTextViewText(R.id.w_cc_t, n.toString())
                    cell.setTextColor(R.id.w_cc_t, if (level >= 3) ui.s.onPrimary else ui.s.onVariant)
                } else cell.setViewVisibility(R.id.w_cc_t, android.view.View.GONE)
                val say = ui.fmtDay(day, "d MMMM") + if (!ui.hide && v > 0.0) ", " + ui.money.format(v) else ""
                cell.setContentDescription(R.id.w_cc, say)
                cell.setOnClickPendingIntent(R.id.w_cc, ui.link("history?date=${ui.fmtDay(day, "yyyy-MM-dd")}", "d$n"))
                row.addView(R.id.w_cr, cell)
            }
            grid.addView(R.id.w_box, row)
        }
        ui.content(r, grid)
        if (!any) {
            ui.content(r, ui.body(ui.str["calEmpty"]))
        } else if (legend) {
            val line = ui.rv(R.layout.w_hbox_wrap)
            line.addView(R.id.w_box, ui.rv(R.layout.w_hflex))
            line.addView(R.id.w_box, ui.styled(R.layout.w_link, ui.str["calLess"], ui.s.onVariant, 11f))
            for (i in 0..4) {
                val sw = ui.rv(R.layout.w_swatch)
                ui.tint(sw, R.id.w_sw, if (i == 0) ui.s.container else ui.tone(ui.s.primary, heatAlpha[i - 1]))
                line.addView(R.id.w_box, sw)
            }
            line.addView(R.id.w_box, ui.styled(R.layout.w_link, ui.str["calMore"], ui.s.onVariant, 11f))
            ui.content(r, line)
        }
        return r
    }
}

/** Alpha composite helper for tinted fills (colours come from the scheme). */
internal object ColorUtilsAlpha {
    fun over(fg: Int, base: Int, a: Float): Int = androidx.core.graphics.ColorUtils.compositeColors(
        androidx.core.graphics.ColorUtils.setAlphaComponent(fg, (a * 255).toInt()), base,
    )
}
