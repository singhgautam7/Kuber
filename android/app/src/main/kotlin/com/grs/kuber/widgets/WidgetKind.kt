package com.grs.kuber.widgets

/** A widget design's grid size in launcher cells. */
data class Cells(val cols: Int, val rows: Int)

/**
 * The widget designs (handoff Part F). Several providers can render one kind:
 * the retired 7.0 providers stay registered and render the new designs, so a
 * placed instance keeps working. [dataKey] is the prefs key Flutter writes;
 * [sizes] are the layout steps (smallest first), [default] the one a fresh
 * placement gets. Phase 2 adds kinds here and a renderer in WidgetRenderers.
 */
enum class WidgetKind(
    val id: String,
    val dataKey: String?,
    val sizes: List<Cells>,
    val default: Cells,
    /** Lists whose row count follows the height (extra layout steps, 40 dp apart). */
    val listLike: Boolean = false,
) {
    NET("monthly_net", "wseries", listOf(Cells(2, 1), Cells(2, 2), Cells(4, 2)), Cells(2, 2)),
    ACCOUNT("account_balance", "acct_index", listOf(Cells(2, 1), Cells(2, 2)), Cells(2, 2)),
    SMS("sms_badge", "sms_badge", listOf(Cells(1, 1), Cells(2, 1)), Cells(2, 1)),
    EVENTS(
        "upcoming_events", "upcoming_events",
        listOf(Cells(2, 2), Cells(4, 2), Cells(4, 3)), Cells(4, 2), listLike = true,
    ),
    RECENT(
        "recent_transactions", "recent_transactions",
        listOf(Cells(4, 2), Cells(4, 3), Cells(4, 4)), Cells(4, 3), listLike = true,
    ),
    QUICK("quick_actions", null, listOf(Cells(4, 1), Cells(2, 2), Cells(4, 2)), Cells(4, 1)),
    TRENDS("trends", "wseries", listOf(Cells(2, 2), Cells(4, 2), Cells(4, 3)), Cells(4, 2)),
    DONUT("category_donut", "category_donut", listOf(Cells(2, 2), Cells(4, 2)), Cells(4, 2)),
    BUDGET(
        "budget_status", "budget_status",
        listOf(Cells(2, 2), Cells(4, 2), Cells(4, 3)), Cells(4, 3), listLike = true,
    ),
    NOTES("notes", "notes", listOf(Cells(2, 2), Cells(4, 2), Cells(4, 3)), Cells(4, 3)),
    ASK("ask_kuber", null, listOf(Cells(4, 1)), Cells(4, 1)),
    VOICE("voice_add", null, listOf(Cells(1, 1)), Cells(1, 1)),
    QUICK_ADD("quick_add", null, listOf(Cells(1, 1)), Cells(1, 1)),
    TODAY("today_spending", "wseries", listOf(Cells(2, 1), Cells(2, 2)), Cells(2, 1)),
    LEDGER("lent_borrowed", "lent_borrowed", listOf(Cells(2, 2), Cells(4, 2)), Cells(2, 2)),
    CALENDAR("spending_calendar", "wseries", listOf(Cells(4, 3), Cells(4, 4)), Cells(4, 3));

    companion object {
        /** Provider simple class name -> kind. Retired providers map to their replacement. */
        private val byProvider = mapOf(
            "MonthlyNetWidgetProvider" to NET,
            "AccountBalanceWidgetProvider" to ACCOUNT,
            "SmsImportBadgeWidgetProvider" to SMS,
            "UpcomingEventsWidgetProvider" to EVENTS,
            "RecentTransactionsWidgetProvider" to RECENT,
            "QuickActionsV2WidgetProvider" to QUICK,
            "QuickActionsWidgetProvider" to QUICK, // retired 4x1
            "QuickActionsExtendedWidgetProvider" to QUICK, // retired 4x3
            "ChartWithRangeWidgetProvider" to TRENDS,
            "ChartCompactWidgetProvider" to TRENDS, // retired 4x2 chart
            "CategoryDonutWidgetProvider" to DONUT,
            "BudgetStatusWidgetProvider" to BUDGET,
            "NotesWidgetProvider" to NOTES,
            "AskKuberWidgetProvider" to ASK,
            "VoiceAddWidgetProvider" to VOICE,
            "QuickAddWidgetProvider" to QUICK_ADD,
            "TodaySpendingWidgetProvider" to TODAY,
            "LedgerWidgetProvider" to LEDGER,
            "SpendingCalendarWidgetProvider" to CALENDAR,
        )

        /** Every provider class that renders a kind, for update broadcasts. */
        val providers: List<String> get() = byProvider.keys.toList()

        fun forProvider(simpleName: String): WidgetKind? = byProvider[simpleName]
    }
}

/** Grid maths: Android's cell size guidance, `70 * n - 30` dp. */
object Grid {
    fun minDp(cells: Int): Int = 70 * cells - 30

    /**
     * Height a row step needs: the design's cell (94 dp, so 180 / 274 / 368 dp for
     * 2 / 3 / 4 rows). Launcher rows today are 100 to 120 dp, so `70n - 30` would
     * pick the next step up on every phone and squeeze it (a 2-row widget drawn
     * with the 3-row layout).
     */
    fun minRowDp(rows: Int): Int = if (rows <= 1) 40 else 94 * rows - 8

    private fun fits(c: Cells, wDp: Float, hDp: Float) = minDp(c.cols) <= wDp + 0.5f && minRowDp(c.rows) <= hDp + 0.5f

    /**
     * The layout step for a widget of [wDp] x [hDp]: the largest that fits (between
     * steps the closest smaller one); if none fits, the one that overflows least.
     */
    fun step(kind: WidgetKind, wDp: Float, hDp: Float): Cells =
        kind.sizes.lastOrNull { fits(it, wDp, hDp) }
            ?: kind.sizes.minByOrNull {
                maxOf(0f, minDp(it.cols) - wDp) + maxOf(0f, minRowDp(it.rows) - hDp)
            }!!

    /**
     * The (width, height) dp keys of the RemoteViews size map on Android 12+: one
     * per layout step, plus extra heights so lists, charts and labels use the
     * space between steps (one-row cells, the design steps and Pixel rows of 104 + 120n dp). Only sizes some
     * step fits are emitted. Only used until the launcher reports the real sizes
     * (OPTION_APPWIDGET_SIZES), see WidgetUpdater.
     */
    fun keys(kind: WidgetKind): List<Pair<Int, Int>> {
        val widths = kind.sizes.map { minDp(it.cols) }.distinct()
        val minH = minRowDp(kind.sizes.minOf { it.rows })
        val maxH = minRowDp(kind.sizes.maxOf { it.rows }) + 60
        val heights = (listOf(40, 72, 86, 104, 150, 180, 224, 274, 344, 368, 428).filter { it in minH..maxH } + minRowDp(kind.sizes.first().rows)).distinct()
        val out = ArrayList<Pair<Int, Int>>()
        for (w in widths) for (h in heights) {
            if (kind.sizes.any { fits(it, w.toFloat(), h.toFloat()) }) out.add(w to h)
        }
        return out.take(16)
    }
}
