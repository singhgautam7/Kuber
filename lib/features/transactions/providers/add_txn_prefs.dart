import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/motion/motion_level.dart';
import '../../../core/utils/prefs_keys.dart';

/// Configure add transaction (v7.1.0). Read once in main() with the other
/// boot prefs ([MotionBoot.fromPrefs]), so opening Add transaction never
/// touches storage. Defaults keep 7.0 behaviour for updating users.
@immutable
class AddTxnPrefs {
  final bool autofillAmount;
  final bool autofillCategory;
  final bool autofillAccount;
  final bool autofillNote;
  final bool autofillTags;
  final bool quickAmountsVisible;

  /// Signed whole rupees in chip order: +50 adds, -50 takes away.
  final List<int> quickAmounts;

  static const defaultQuickAmounts = [50, 100, 500, 1000];

  const AddTxnPrefs({
    this.autofillAmount = true,
    this.autofillCategory = true,
    this.autofillAccount = true,
    this.autofillNote = false,
    this.autofillTags = false,
    this.quickAmountsVisible = true,
    this.quickAmounts = defaultQuickAmounts,
  });

  factory AddTxnPrefs.fromPrefs(SharedPreferences p) {
    final raw = p.getStringList(PrefsKeys.quickAmounts);
    final parsed = raw?.map(int.tryParse).whereType<int>().toList();
    return AddTxnPrefs(
      autofillAmount: p.getBool(PrefsKeys.autofillAmount) ?? true,
      autofillCategory: p.getBool(PrefsKeys.autofillCategory) ?? true,
      autofillAccount: p.getBool(PrefsKeys.autofillAccount) ?? true,
      autofillNote: p.getBool(PrefsKeys.autofillNote) ?? false,
      autofillTags: p.getBool(PrefsKeys.autofillTags) ?? false,
      quickAmountsVisible: p.getBool(PrefsKeys.quickAmountsVisible) ?? true,
      quickAmounts: (parsed != null && parsed.length == 4)
          ? List.unmodifiable(parsed)
          : defaultQuickAmounts,
    );
  }

  /// True when no autofill field is on ("Off: only the name is filled").
  bool get autofillOff =>
      !autofillAmount &&
      !autofillCategory &&
      !autofillAccount &&
      !autofillNote &&
      !autofillTags;

  bool get quickAmountsAreDefault => listEquals(quickAmounts, defaultQuickAmounts);

  AddTxnPrefs copyWith({
    bool? autofillAmount,
    bool? autofillCategory,
    bool? autofillAccount,
    bool? autofillNote,
    bool? autofillTags,
    bool? quickAmountsVisible,
    List<int>? quickAmounts,
  }) =>
      AddTxnPrefs(
        autofillAmount: autofillAmount ?? this.autofillAmount,
        autofillCategory: autofillCategory ?? this.autofillCategory,
        autofillAccount: autofillAccount ?? this.autofillAccount,
        autofillNote: autofillNote ?? this.autofillNote,
        autofillTags: autofillTags ?? this.autofillTags,
        quickAmountsVisible: quickAmountsVisible ?? this.quickAmountsVisible,
        quickAmounts: quickAmounts ?? this.quickAmounts,
      );

  @override
  bool operator ==(Object other) =>
      other is AddTxnPrefs &&
      other.autofillAmount == autofillAmount &&
      other.autofillCategory == autofillCategory &&
      other.autofillAccount == autofillAccount &&
      other.autofillNote == autofillNote &&
      other.autofillTags == autofillTags &&
      other.quickAmountsVisible == quickAmountsVisible &&
      listEquals(other.quickAmounts, quickAmounts);

  @override
  int get hashCode => Object.hash(autofillAmount, autofillCategory,
      autofillAccount, autofillNote, autofillTags, quickAmountsVisible,
      Object.hashAll(quickAmounts));
}

/// Sync notifier seeded from the boot read. Widgets on the form watch one
/// field with `.select(...)`, so a change rebuilds only what shows it.
class AddTxnPrefsNotifier extends Notifier<AddTxnPrefs> {
  /// Test hook: counts storage writes (Add transaction must never read).
  @visibleForTesting
  static int writes = 0;

  @override
  AddTxnPrefs build() => ref.watch(bootMotionProvider).addTxn;

  Future<void> update(AddTxnPrefs next) async {
    if (next == state) return;
    state = next;
    writes++;
    try {
      final p = await SharedPreferences.getInstance();
      await Future.wait([
        p.setBool(PrefsKeys.autofillAmount, next.autofillAmount),
        p.setBool(PrefsKeys.autofillCategory, next.autofillCategory),
        p.setBool(PrefsKeys.autofillAccount, next.autofillAccount),
        p.setBool(PrefsKeys.autofillNote, next.autofillNote),
        p.setBool(PrefsKeys.autofillTags, next.autofillTags),
        p.setBool(PrefsKeys.quickAmountsVisible, next.quickAmountsVisible),
        p.setStringList(PrefsKeys.quickAmounts,
            next.quickAmounts.map((e) => '$e').toList()),
      ]);
    } catch (e) {
      debugPrint('Kuber: add transaction settings not saved: $e');
    }
  }
}

final addTxnPrefsProvider =
    NotifierProvider<AddTxnPrefsNotifier, AddTxnPrefs>(AddTxnPrefsNotifier.new);

/// One-time "New" badge on Voice add in the + menu (v7.1.0).
class VoiceAddBadgeSeenNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(bootMotionProvider).voiceAddBadgeSeen;

  Future<void> markSeen() async {
    if (state) return;
    state = true;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(PrefsKeys.voiceAddBadgeSeen, true);
    } catch (e) {
      debugPrint('Kuber: voice add badge flag not saved: $e');
    }
  }
}

final voiceAddBadgeSeenProvider =
    NotifierProvider<VoiceAddBadgeSeenNotifier, bool>(
        VoiceAddBadgeSeenNotifier.new);
