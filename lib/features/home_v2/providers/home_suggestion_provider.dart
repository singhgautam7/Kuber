import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/home_widget_bridge.dart';
import '../../../core/database/isar_service.dart';
import '../../../core/utils/prefs_keys.dart';
import '../../accounts/providers/account_provider.dart';
import '../../budgets/providers/budget_provider.dart';
import '../../categories/providers/category_provider.dart';
import '../../investments/data/investment.dart';
import '../../kuber_cards/data/card_vault_meta.dart';
import '../../kuber_cards/data/stored_card.dart';
import '../../ledger/data/ledger.dart';
import '../../loans/data/loan.dart';
import '../../notes/data/kuber_note.dart';
import '../../pro/paywall/pro_state.dart';
import '../../pro/promo/home_promo_banner.dart';
import '../../pro/trial/trial_checklist.dart';
import '../../pro/trial/trial_state.dart';
import '../../pro/trial/trial_suggestions.dart';
import '../../recurring/providers/recurring_provider.dart';
import '../../settings/providers/settings_provider.dart';
import '../../sms_import/data/sms_import_repository.dart';
import '../../sms_import/providers/sms_import_provider.dart';
import '../../sms_import/data/sms_transaction.dart';
import '../../transactions/data/transaction.dart';
import '../../transactions/providers/transaction_provider.dart';
import '../../widget_editor/providers/widget_editor_provider.dart';
import '../engine/suggestion_engine.dart';
import '../engine/suggestion_scheduler.dart';
import '../../why_kuber/why_kuber_store.dart';
import 'home_v2_provider.dart';

/// What the top slot shows for suggestions this session.
class SuggestionView {
  /// The card on screen, or null.
  final SgCandidate? card;

  /// In-card success (data types) after the flow was saved.
  final bool success;

  /// Bumped on every change so the slot animates in / out.
  final int version;

  const SuggestionView({this.card, this.success = false, this.version = 0});
}

/// Suggestion state for Home v2 (suggestion-rules.md §3).
///
/// Cost model: [resolve] is called by the top slot once the on-open batch is
/// ready and does nothing more than once per session. It returns before
/// touching any data when the install or session is not eligible (v1, Get
/// started not graduated 24 h ago, setting off, promo visible, session
/// locked) or when only a new suggestion could show and today's allowance or
/// the dismiss cooldown blocks it. Otherwise it builds one snapshot from
/// data already in memory plus a few Isar counts and runs the rules once.
class HomeSuggestionNotifier extends Notifier<SuggestionView> {
  int? _resolvedSession;
  int? _lockedSession;

  /// Intro cards hidden with Not now, for one session (they do not lock the
  /// other cards).
  int? _introHiddenSession;
  final _introHidden = <SgType>{};

  bool _introHiddenNow(SgType t) =>
      _introHiddenSession == ref.read(homeSessionProvider) &&
      _introHidden.contains(t);
  bool _resolving = false;

  /// Store before the last dismiss, for Undo.
  SgStore? _beforeDismiss;

  @override
  SuggestionView build() {
    // Tour finished from any entry (More, Welcome): the card goes now.
    void onSeen() {
      if (state.card?.type == SgType.whyKuber) _show(null);
    }

    WhyKuberStore.seenSignal.addListener(onSeen);
    ref.onDispose(() => WhyKuberStore.seenSignal.removeListener(onSeen));
    return const SuggestionView();
  }

  bool get _sessionLocked => _lockedSession == ref.read(homeSessionProvider);

  Future<SgStore> _loadStore() async {
    final p = await SharedPreferences.getInstance();
    return SgStore.decode(
      instances: p.getString(PrefsKeys.sgInstances),
      lastNewShownDay: p.getInt(PrefsKeys.sgLastNewShownDay),
      lastDismissAt: p.getString(PrefsKeys.sgLastDismissAt),
      suppressed: p.getString(PrefsKeys.sgTypeSuppressedUntil),
    );
  }

  Future<void> _saveStore(SgStore s) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(PrefsKeys.sgInstances, s.encodeInstances());
    final day = s.lastNewShownDay;
    if (day == null) {
      await p.remove(PrefsKeys.sgLastNewShownDay);
    } else {
      await p.setInt(PrefsKeys.sgLastNewShownDay, day);
    }
    final d = s.lastDismissAt;
    if (d == null) {
      await p.remove(PrefsKeys.sgLastDismissAt);
    } else {
      await p.setString(PrefsKeys.sgLastDismissAt, d.toIso8601String());
    }
    await p.setString(PrefsKeys.sgTypeSuppressedUntil, s.encodeSuppressed());
  }

  bool _eligible(DateTime now) {
    final s = ref.read(homeV2Provider);
    return SgScheduler.eligible(
      isV2: s.isV2,
      gsGraduatedAt: s.gsGraduatedAt,
      setting: s.sgSetting,
      promoVisible: ref.read(homePromoVisibleProvider),
      sessionLocked: _sessionLocked,
      now: now,
    );
  }

  /// The intro card for this session, if any (plan §4), in this order: Why
  /// Kuber; Pro trial claim (free, eligible, trial sheet not shown this session); Quick Add intro (2+ transactions, Quick Add on Home); Import from
  /// SMS (3+ transactions, Android, SMS permission not given). Same gate as
  /// Why Kuber: Get started graduated, Suggestions on, no promo, no Not now
  /// this session.
  Future<SgCandidate?> _introCard() async {
    final s = ref.read(homeV2Provider);
    if (!s.isV2 || !s.gsGraduated) return null; // no reads for v1 / day 1
    final p = await SharedPreferences.getInstance();
    final base = SgScheduler.whyKuberEligible(
      isV2: s.isV2,
      gsGraduated: s.gsGraduated,
      setting: s.sgSetting,
      promoVisible: ref.read(homePromoVisibleProvider),
      sessionLocked: _sessionLocked,
      tourSeen: false,
      cardDismissed: false,
    );
    if (!base) return null;
    if (!_introHiddenNow(SgType.whyKuber) &&
        !await WhyKuberStore.seen() &&
        !await WhyKuberStore.cardDismissed()) {
      return kWhyKuberCard;
    }
    final claim = ref.read(trialSuggestionsProvider);
    if (!_introHiddenNow(SgType.proTrialClaim) &&
        claim.loaded &&
        !claim.claimDismissed &&
        !TrialSession.sheetShown &&
        ref.read(proTrialProvider).eligible &&
        !ref.read(kuberProStateProvider).isPro) {
      return kProTrialClaimCard;
    }
    final trialCard = await _trialCard();
    if (trialCard != null) return trialCard;
    final count = await ref.read(isarProvider).transactions.count();
    if (count < 2) return null;
    final quickOnHome = (ref.read(homeWidgetsProvider).valueOrNull ?? const [])
        .any((c) => c.id == 'quick_add' && c.enabled);
    if (quickOnHome &&
        !_introHiddenNow(SgType.quickAddIntro) &&
        !(p.getBool(PrefsKeys.introQuickAddDone) ?? false)) {
      return kQuickAddIntroCard;
    }
    if (count >= 3 &&
        !kIsWeb &&
        Platform.isAndroid &&
        !_introHiddenNow(SgType.smsImportIntro) &&
        !(p.getBool(PrefsKeys.introSmsDone) ?? false) &&
        !await ref.read(smsInboxServiceProvider).checkPermission()) {
      return kSmsIntroCard;
    }
    return null;
  }

  /// The trial's Home card (feature suggestion or day 12 to 14 reminder) by
  /// the rules in `resolveSlot`, or null. Fixes the day's feature on first show.
  Future<SgCandidate?> _trialCard() async {
    final trial = ref.read(proTrialProvider);
    if (!trial.isActive) return null; // free users: no reads
    await ProTrialChecklist.load();
    final s = ref.read(trialSuggestionsProvider);
    final slot = resolveSlot(
      place: ProSuggestionPlace.home,
      isPro: ref.read(kuberProStateProvider).isPro,
      trial: trial,
      tried: ProTrialChecklist.tried.value,
      state: s,
      sheetShownThisSession: TrialSession.sheetShown,
    );
    switch (slot) {
      case SlotReminder(:final last):
        if (_introHiddenNow(SgType.proTrialReminder)) return null;
        return SgCandidate(
          type: SgType.proTrialReminder,
          key: 'pro_trial_rem_${last ? 'last' : 'r3'}',
          data: {'last': last},
        );
      case SlotSuggestion(:final feature):
        if (_introHiddenNow(SgType.proTrialSuggestion)) return null;
        final key = trialDayKey(trial.now);
        if (s.dayKey != key) {
          ref.read(trialSuggestionsProvider.notifier).commitDay(key, feature);
        }
        return SgCandidate(
          type: SgType.proTrialSuggestion,
          key: 'pro_trial_s_${feature.name}',
          data: {'feature': feature.name},
        );
      case null:
        return null;
    }
  }

  /// Close / Undo on an intro card: its own flag.
  Future<void> _setIntroClosed(SgCandidate c, bool closed) async {
    final p = await SharedPreferences.getInstance();
    final trial = ref.read(trialSuggestionsProvider.notifier);
    switch (c.type) {
      case SgType.whyKuber:
        await WhyKuberStore.setCardDismissed(closed);
      case SgType.proTrialClaim:
        trial.setClaimDismissed(closed);
      case SgType.proTrialSuggestion:
        final f = ProTrialFeature.values.byName(c.data['feature'] as String);
        closed ? trial.dismiss(f) : trial.restore(f);
      case SgType.proTrialReminder:
        final last = c.data['last'] == true;
        closed ? trial.dismissReminder(last) : trial.restoreReminder(last);
      case SgType.smsImportIntro:
        await p.setBool(PrefsKeys.introSmsDone, closed);
      default:
        await p.setBool(PrefsKeys.introQuickAddDone, closed);
    }
  }

  Future<Set<SgType>> _movedBack() async {
    final p = await SharedPreferences.getInstance();
    return {
      for (final k in p.getStringList(PrefsKeys.trackingChoices) ?? const [])
        ?kTrackingMovesBack[k],
    };
  }

  /// Dev tools: run the rules again now, ignoring this session's lock.
  Future<void> runNow() {
    _lockedSession = null;
    return resolve(force: true);
  }

  /// Picks this session's card (at most once per session).
  Future<void> resolve({bool force = false}) async {
    final session = ref.read(homeSessionProvider);
    if (_resolving || (!force && _resolvedSession == session)) return;
    _resolving = true;
    try {
      _resolvedSession = session;
      final now = DateTime.now();
      final intro = await _introCard();
      if (intro != null) return _show(intro);
      if (!_eligible(now)) return _show(null);
      var store = await _loadStore();
      if (SgScheduler.activeInstance(store) == null &&
          SgScheduler.newBlocked(store, now)) {
        return _show(null);
      }
      final sw = Stopwatch()..start();
      final input = await buildInput(now);
      final built = sw.elapsedMilliseconds;
      final candidates = SuggestionEngine.evaluate(input);
      // Logged in every build mode: one line per session, used for the
      // on-device timing in specs/home-v2/performance-review.md.
      debugPrint(
        'Kuber homeV2: rules on ${input.txns.length} recent / '
        '${input.totalTxnCount} txns: input $built ms, '
        'rules ${sw.elapsedMilliseconds - built} ms',
      );
      final r = SgScheduler.select(
        store,
        candidates,
        now,
        movedBack: await _movedBack(),
      );
      store = r.store;
      await _saveStore(store);
      _show(r.shown);
    } finally {
      _resolving = false;
    }
  }

  void _show(SgCandidate? c, {bool success = false}) {
    state = SuggestionView(
      card: c,
      success: success,
      version: state.version + 1,
    );
  }

  /// Snapshot for the rules: transactions already in memory (last 130
  /// days), lists the app already holds, and Isar `count()` calls.
  Future<SgInput> buildInput(DateTime now) async {
    final isar = ref.read(isarProvider);
    final all = await ref.read(transactionListProvider.future);
    final from = now.subtract(const Duration(days: SgInput.lookBackDays));
    final txns = [
      for (final t in all)
        if (!t.createdAt.isBefore(from) && !t.isBalanceAdjustment)
          SgTxn(
            at: t.createdAt,
            amount: t.amount,
            isExpense: t.type == 'expense',
            isTransfer: t.isTransfer,
            name: t.name,
            categoryId: t.categoryId,
            accountId: t.accountId,
            fromSms: t.importSource == 'sms',
            smsText: t.importedFromSms,
            note: t.notes,
            linkedType: t.linkedRuleType,
          ),
    ];
    final categories = await ref.read(categoryListProvider.future);
    final accounts = await ref.read(allAccountsProvider.future);
    final rules = await ref.read(recurringListProvider.future);
    final budgets = await ref.read(budgetListProvider.future);
    final staged = await isar.smsTransactions
        .filter()
        .reviewStatusEqualTo(SmsReviewStatus.unreviewed)
        .smsDateGreaterThan(now.subtract(const Duration(days: 60)))
        .findAll();
    final notes = await isar.kuberNotes
        .filter()
        .updatedAtGreaterThan(now.subtract(const Duration(days: 30)))
        .findAll();
    final snap = ref.read(homeV2Provider);
    final installAge = snap.installedAt == null
        ? 0
        : now.difference(snap.installedAt!).inDays;
    final isAndroid = !kIsWeb && Platform.isAndroid;
    final homeConfigs = ref.read(homeWidgetsProvider).valueOrNull ?? const [];

    // Platform calls only when the home-widget rule could pass otherwise.
    bool? pinSupported;
    bool? hasWidget;
    if (isAndroid && installAge >= 7 && all.length >= 15) {
      try {
        pinSupported = await HomeWidgetBridge.isPinSupported();
        hasWidget = await HomeWidgetBridge.hasPlacedWidget();
      } catch (_) {
        pinSupported = false;
      }
    }

    return SgInput(
      now: now,
      txns: txns,
      totalTxnCount: all.length,
      staged: [
        for (final s in staged)
          SgStagedSms(
            at: s.smsDate,
            text: s.rawSms,
            sender: s.senderId,
            amount: s.parsedAmount,
          ),
      ],
      categoryNames: {for (final c in categories) '${c.id}': c.name},
      accounts: [
        for (final a in accounts)
          if (!a.isDisabled)
            SgAccount(
              id: a.id,
              name: a.name,
              isCreditCard: a.isCreditCard,
              isBank: a.type == 'bank' && !a.isCreditCard,
              billingDay: a.billGenerationDay,
            ),
      ],
      rules: [
        for (final r in rules)
          SgRule(
            name: r.name,
            categoryId: r.categoryId,
            amount: r.amount,
            active: !r.isPaused,
          ),
      ],
      automations: [
        for (final l
            in await isar.loans.filter().isCompletedEqualTo(false).findAll())
          SgRule(name: l.name, categoryId: l.categoryId, amount: l.emiAmount),
        for (final inv in await isar.investments.where().findAll())
          if ((inv.sipAmount ?? 0) > 0)
            SgRule(
              name: inv.name,
              categoryId: inv.categoryId,
              amount: inv.sipAmount!,
            ),
      ],
      activeBudgetCategoryIds: {
        for (final b in budgets)
          if (b.isActive) b.categoryId,
      },
      loanCount: await isar.loans.count(),
      investmentCount: await isar.investments.count(),
      ledgerCount: await isar.ledgers.count(),
      kuberCardCount: await isar.storedCards.count(),
      cardsSetupStarted: await isar.cardVaultMetas.count() > 0,
      notes: [
        for (final n in notes)
          SgNote(at: n.updatedAt, title: n.title, body: noteText(n.content)),
      ],
      languageCode:
          ref.read(settingsProvider).valueOrNull?.locale.languageCode ?? 'en',
      askOpened: snap.askOpened,
      voiceUsed: snap.voiceUsed,
      quickAddOnHome: homeConfigs.any((c) => c.id == 'quick_add' && c.enabled),
      // ponytail: "a speech recognizer is available" is read as "Android".
      // speech_to_text's initialize() can raise the mic permission prompt,
      // which a background check must never do.
      speechAvailable: isAndroid,
      isAndroid: isAndroid,
      pinWidgetSupported: pinSupported,
      hasHomeWidget: hasWidget,
      installAgeDays: installAge,
    );
  }

  // ── Card actions ─────────────────────────────────────────────────────

  /// Main action returned. Data types: accepted only if the flow saved
  /// (the trigger is now false). Discovery types: accepted on tap.
  Future<void> afterMainAction(SgCandidate c) async {
    if (c.type.isIntro) {
      // Why Kuber: done once the tour was seen (page 5). Quick Add and SMS
      // intros: done on tap. Then the next card or the normal pass.
      if (c.type == SgType.whyKuber && !await WhyKuberStore.seen()) return;
      if (c.type == SgType.proTrialSuggestion ||
          c.type == SgType.proTrialReminder) {
        // The feature may now be tried: keep the card unless the rules moved on.
        if (await _trialCard() != null) return;
      } else if (c.type != SgType.whyKuber) {
        await _setIntroClosed(c, true);
      }
      _show(null);
      await Future<void>.delayed(const Duration(milliseconds: 830));
      return resolve(force: true);
    }
    final now = DateTime.now();
    var store = await _loadStore();
    final before = store;
    if (!c.type.isDiscovery) {
      final input = await buildInput(now);
      final stillTrue = SuggestionEngine.evaluate(
        input,
      ).any((x) => x.key == c.key);
      if (stillTrue) return; // left without saving: card stays
    }
    store = SgScheduler.accept(store, c.key, now);
    await _saveStore(store);
    if (c.type.isDiscovery) {
      _show(null);
    } else {
      _show(c, success: true);
    }
    // Next suggestion only when today's new allowance is unused.
    if (SgScheduler.canShowNextAfterAccept(before, now)) {
      await Future<void>.delayed(
        Duration(milliseconds: c.type.isDiscovery ? 830 : 1600 + 230 + 600),
      );
      await resolve(force: true);
    }
  }

  /// Hides the in-card success (after its 1600 ms hold).
  void clearSuccess() {
    if (state.success) _show(null);
  }

  Future<void> notNow(SgCandidate c) async {
    if (c.type.isIntro) {
      // One-time card: Not now only hides this card for this session.
      final session = ref.read(homeSessionProvider);
      if (_introHiddenSession != session) _introHidden.clear();
      _introHiddenSession = session;
      _introHidden.add(c.type);
      return _show(null);
    }
    final store = SgScheduler.notNow(await _loadStore(), c.key, DateTime.now());
    await _saveStore(store);
    _lockedSession = ref.read(homeSessionProvider);
    _show(null);
  }

  Future<void> dismiss(SgCandidate c) async {
    if (c.type.isIntro) {
      await _setIntroClosed(c, true);
      return _show(null);
    }
    final before = await _loadStore();
    _beforeDismiss = before;
    await _saveStore(SgScheduler.dismiss(before, c.key, DateTime.now()));
    _lockedSession = ref.read(homeSessionProvider);
    _show(null);
  }

  /// Undo on the dismiss snackbar: back to active, lock and cooldown cleared.
  Future<void> undoDismiss(SgCandidate c) async {
    if (c.type.isIntro) {
      await _setIntroClosed(c, false);
      return _show(c);
    }
    final before = _beforeDismiss;
    if (before == null) return;
    _beforeDismiss = null;
    await _saveStore(before);
    _lockedSession = null;
    _show(c);
  }

  /// Dev tools: show [c] now, skipping eligibility, caps and cooldowns.
  Future<void> force(SgCandidate c) async {
    final now = DateTime.now();
    final store = await _loadStore();
    final prev = store.instances[c.key];
    final next = store.withInstance(
      (prev ?? SgInstance(key: c.key, type: c.type)).copyWith(
        state: SgState.active,
        firstShownAt: prev?.firstShownAt ?? now,
        shownDays: [SgScheduler.dayStamp(now)],
        snoozedUntil: () => null,
        resolvedAt: () => null,
      ),
    );
    await _saveStore(next);
    _lockedSession = null;
    _resolvedSession = ref.read(homeSessionProvider);
    _show(c);
  }
}

final homeSuggestionProvider =
    NotifierProvider<HomeSuggestionNotifier, SuggestionView>(
      HomeSuggestionNotifier.new,
    );

/// Plain text of a Kuber note (Quill delta JSON).
String noteText(String content) {
  try {
    final ops = jsonDecode(content) as List;
    return [
      for (final o in ops)
        if (o is Map && o['insert'] is String) o['insert'] as String,
    ].join();
  } catch (_) {
    return content;
  }
}
