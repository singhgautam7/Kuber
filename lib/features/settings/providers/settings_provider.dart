import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/notification_service.dart';

import '../../../core/services/widget_sync_service.dart';
import '../../../core/theme/kuber_tokens.dart';
import '../../../core/theme/theme_families.dart' show resolveVariant;
import '../../../core/utils/currency_data.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/prefs_keys.dart';
import '../../../core/utils/locale_font.dart';

// Each derived settings provider narrows to just its field with `.select()` so
// toggling one setting (e.g. privacy mode) doesn't invalidate the others and
// force every consumer of them to rebuild. Riverpod short-circuits when the
// selected value is `==`-equal to the previous.

/// Currency code + number system read from prefs in `_bootstrap`, so the first
/// frame formats amounts in the user's currency while [settingsProvider]
/// hydrates (same pattern as [bootThemeProvider]).
final bootNumberFormatProvider = Provider<(String, NumberSystem)>(
  (ref) => ('INR', NumberSystem.indian),
);

/// "Show currency code instead of symbol", read in `_bootstrap`.
final bootShowCurrencyCodeProvider = Provider<bool>((ref) => false);

final formatterProvider = Provider<AppFormatter>((ref) {
  final bootSystem = ref.watch(bootNumberFormatProvider).$2;
  final system = ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.numberSystem ?? bootSystem));
  final currency = ref.watch(currencyProvider);
  final bootCode = ref.watch(bootShowCurrencyCodeProvider);
  final showCode = ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.showCurrencyCode ?? bootCode));
  return AppFormatter.current =
      AppFormatter(system: system, currency: currency, showCode: showCode);
});

final appVersionProvider = FutureProvider<String>((ref) async {
  final packageInfo = await PackageInfo.fromPlatform();
  return packageInfo.version;
});

final settingsProvider = AsyncNotifierProvider<SettingsNotifier, SettingsState>(
  SettingsNotifier.new,
);

final currencyProvider = Provider<KuberCurrency>((ref) {
  final bootCode = ref.watch(bootNumberFormatProvider).$1;
  final code = ref.watch(
      settingsProvider.select((s) => s.valueOrNull?.currency ?? bootCode));
  return currencyFromCode(code);
});

final localeProvider = Provider<Locale>((ref) {
  return ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.locale ?? const Locale('en')));
});

/// Theme values read synchronously from SharedPreferences in `_bootstrap`
/// (before `runApp`) and injected as an override. They are the pre-hydration
/// fallback for [themeModeProvider] / [themeVariantProvider], so the first
/// frame already renders the persisted theme with no flash while the async
/// [settingsProvider] loads.
final bootThemeProvider = Provider<(ThemeMode, ThemeVariant)>(
  (ref) => (ThemeMode.system, ThemeVariant.signature),
);

final themeModeProvider = StateProvider<ThemeMode>((ref) {
  final boot = ref.watch(bootThemeProvider).$1;
  return ref
      .watch(settingsProvider.select((s) => s.valueOrNull?.themeMode ?? boot));
});

final themeVariantProvider = Provider<ThemeVariant>((ref) {
  final boot = ref.watch(bootThemeProvider).$2;
  return ref.watch(
      settingsProvider.select((s) => s.valueOrNull?.themeVariant ?? boot));
});

final privacyModeProvider = Provider<bool>((ref) {
  return ref.watch(
      settingsProvider.select((s) => s.valueOrNull?.privacyMode ?? false));
});

final navBarStyleProvider = Provider<NavBarStyle>((ref) {
  return ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.navBarStyle ?? NavBarStyle.modern));
});

final moreTabLayoutProvider = Provider<MoreTabLayout>((ref) {
  return ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.moreTabLayout ?? MoreTabLayout.simple));
});

final thresholdFloorProvider = Provider<double>((ref) {
  return ref.watch(
      settingsProvider.select((s) => s.valueOrNull?.thresholdFloor ?? 500));
});

final thresholdCeilingProvider = Provider<double>((ref) {
  return ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.thresholdCeiling ?? 2000));
});

/// 5 discrete text scale multiplier levels.
/// Level 3 is the default (1.0).
const kTextSizeScales = [0.85, 0.925, 1.0, 1.15, 1.30];

final bootTextSizeLevelProvider = Provider<int>((ref) => 3);

final textSizeLevelProvider = Provider<int>((ref) {
  final boot = ref.watch(bootTextSizeLevelProvider);
  return ref.watch(
    settingsProvider.select((s) => s.valueOrNull?.textSizeLevel ?? boot),
  );
});

final textScaleProvider = Provider<double>((ref) {
  final level = ref.watch(textSizeLevelProvider);
  return kTextSizeScales[(level - 1).clamp(0, 4)];
});

/// Number format setting. [automatic] (vNext default when never chosen):
/// Indian grouping for INR, international otherwise. Stored by index.
enum NumberSystem { indian, international, automatic }

enum SwipeMode { changeTabs, performActions }

// 0=classic, 1=modern. (A former index 2 "futuristic" was removed; the load
// path clamps any stale index 2 back to modern.)
enum NavBarStyle { classic, modern }

enum MoreTabLayout { simple, modern }

/// Default Quick Actions grid (nav-bar long-press). Ids resolve against the
/// shortcut catalog. Order = grid order.
const List<String> kDefaultQuickActionShortcuts = [
  'accounts',
  'investments',
  'ledger',
  'emi-calculator', // tool ids are hyphenated in kShortcutCatalog
  'advanced_analytics',
  'ask_kuber',
  'kuber_cards',
  'categories',
  // v7.1.0. Users who never edited their shortcuts have no stored list and
  // read this default, so they get Data; a saved custom list is kept as is.
  'data',
];

/// Default Add menu (FAB long-press) — the full ordered list of add-entry
/// actions, all reorderable / hide-able via the Customize Add Menu screen. The
/// sheet renders exactly this list, so the setting and the FAB stay in sync.
const List<String> kDefaultAddMenuActions = [
  'add_expense',
  'add_income',
  'transfer',
  'add_note',
  'add_recurring',
  'add_loan',
  'add_investment',
  'lend_borrow',
];

final quickActionShortcutsProvider = Provider<List<String>>((ref) {
  return ref.watch(settingsProvider.select(
      (s) => s.valueOrNull?.quickActionShortcuts ?? kDefaultQuickActionShortcuts));
});

final addMenuActionsProvider = Provider<List<String>>((ref) {
  return ref.watch(settingsProvider
      .select((s) => s.valueOrNull?.addMenuActions ?? kDefaultAddMenuActions));
});

class SettingsState {
  final ThemeMode themeMode;
  final ThemeVariant themeVariant;
  final String currency;
  final String dateFormat;
  final String userName;
  final SwipeMode swipeMode;
  final bool biometricsEnabled;
  final NumberSystem numberSystem;
  final String? defaultAccountId;
  final bool privacyMode;
  final double thresholdFloor;
  final double thresholdCeiling;
  final NavBarStyle navBarStyle;
  final MoreTabLayout moreTabLayout;
  final Locale locale;
  final List<String> quickActionShortcuts;
  final List<String> addMenuActions;
  final int textSizeLevel;
  final bool showCurrencyCode;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.themeVariant = ThemeVariant.signature,
    this.currency = 'INR',
    this.dateFormat = 'dd/MM/yyyy',
    this.userName = '',
    this.swipeMode = SwipeMode.changeTabs,
    this.biometricsEnabled = false,
    this.numberSystem = NumberSystem.indian,
    this.defaultAccountId,
    this.privacyMode = false,
    this.thresholdFloor = 500,
    this.thresholdCeiling = 2000,
    this.navBarStyle = NavBarStyle.classic,
    this.moreTabLayout = MoreTabLayout.simple,
    this.locale = const Locale('en'),
    this.quickActionShortcuts = kDefaultQuickActionShortcuts,
    this.addMenuActions = kDefaultAddMenuActions,
    this.textSizeLevel = 3,
    this.showCurrencyCode = false,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    ThemeVariant? themeVariant,
    String? currency,
    String? dateFormat,
    String? userName,
    SwipeMode? swipeMode,
    bool? biometricsEnabled,
    NumberSystem? numberSystem,
    bool? privacyMode,
    double? thresholdFloor,
    double? thresholdCeiling,
    NavBarStyle? navBarStyle,
    MoreTabLayout? moreTabLayout,
    Locale? locale,
    List<String>? quickActionShortcuts,
    List<String>? addMenuActions,
    int? textSizeLevel,
    bool? showCurrencyCode,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      themeVariant: themeVariant ?? this.themeVariant,
      currency: currency ?? this.currency,
      dateFormat: dateFormat ?? this.dateFormat,
      userName: userName ?? this.userName,
      swipeMode: swipeMode ?? this.swipeMode,
      biometricsEnabled: biometricsEnabled ?? this.biometricsEnabled,
      numberSystem: numberSystem ?? this.numberSystem,
      defaultAccountId: this.defaultAccountId, // ignore: unnecessary_this
      privacyMode: privacyMode ?? this.privacyMode,
      thresholdFloor: thresholdFloor ?? this.thresholdFloor,
      thresholdCeiling: thresholdCeiling ?? this.thresholdCeiling,
      navBarStyle: navBarStyle ?? this.navBarStyle,
      moreTabLayout: moreTabLayout ?? this.moreTabLayout,
      locale: locale ?? this.locale,
      quickActionShortcuts: quickActionShortcuts ?? this.quickActionShortcuts,
      addMenuActions: addMenuActions ?? this.addMenuActions,
      textSizeLevel: textSizeLevel ?? this.textSizeLevel,
      showCurrencyCode: showCurrencyCode ?? this.showCurrencyCode,
    );
  }
}

class SettingsNotifier extends AsyncNotifier<SettingsState> {
  @override
  FutureOr<SettingsState> build() async {
    ref.keepAlive();
    final prefs = await SharedPreferences.getInstance();
    // Same default as main.dart: light on a fresh install until onboarding.
    final themeModeIndex = prefs.getInt(PrefsKeys.themeMode) ??
        (prefs.getBool(PrefsKeys.onboarded) ?? false
            ? ThemeMode.system.index
            : ThemeMode.light.index);
    final themeVariantIndex = prefs.getInt(PrefsKeys.themeVariant) ?? 0;
    final currency = prefs.getString(PrefsKeys.currency) ?? 'INR';
    final dateFormat = prefs.getString('date_format') ?? 'dd/MM/yyyy';
    final userName = prefs.getString(PrefsKeys.userName) ?? '';
    final swipeModeIndex = prefs.getInt(PrefsKeys.swipeMode) ?? 0;
    final biometricsEnabled =
        prefs.getBool(PrefsKeys.biometricsEnabled) ?? false;
    // Never chosen -> Automatic (approved vNext default); an explicit
    // Indian / International choice is kept.
    final numberSystemIndex =
        prefs.getInt(PrefsKeys.numberSystem) ?? NumberSystem.automatic.index;
    final showCurrencyCode = prefs.getBool(PrefsKeys.showCurrencyCode) ?? false;
    final defaultAccountId = prefs.getString(PrefsKeys.defaultAccountId);
    final privacyMode = prefs.getBool(PrefsKeys.privacyMode) ?? false;
    final thresholdFloor = prefs.getDouble(PrefsKeys.thresholdFloor) ?? 500;
    final thresholdCeiling =
        prefs.getDouble(PrefsKeys.thresholdCeiling) ?? 2000;
    final navBarStyleIndex =
        prefs.getInt(PrefsKeys.navBarStyle) ?? NavBarStyle.modern.index;
    final moreTabLayoutIndex =
        prefs.getInt(PrefsKeys.moreTabLayout) ?? MoreTabLayout.simple.index;
    final languageCode = prefs.getString(PrefsKeys.language) ?? 'en';
    final locale = Locale(languageCode);
    AppLocale.current = locale;
    final quickActionShortcuts =
        prefs.getStringList(PrefsKeys.quickActionShortcuts) ??
            kDefaultQuickActionShortcuts;
    final addMenuActions =
        prefs.getStringList(PrefsKeys.addMenuActions) ?? kDefaultAddMenuActions;
    final textSizeLevel = prefs.getInt(PrefsKeys.textSizeLevel) ?? 3;

    return SettingsState(
      themeMode: ThemeMode.values[themeModeIndex],
      themeVariant: resolveVariant(ThemeVariant
          .values[themeVariantIndex.clamp(0, ThemeVariant.values.length - 1)]),
      currency: currency,
      dateFormat: dateFormat,
      userName: userName,
      swipeMode: SwipeMode.values[swipeModeIndex],
      biometricsEnabled: biometricsEnabled,
      numberSystem: NumberSystem.values[
          numberSystemIndex.clamp(0, NumberSystem.values.length - 1)],
      showCurrencyCode: showCurrencyCode,
      defaultAccountId: defaultAccountId,
      privacyMode: privacyMode,
      thresholdFloor: thresholdFloor,
      thresholdCeiling: thresholdCeiling,
      navBarStyle: NavBarStyle
          .values[navBarStyleIndex.clamp(0, NavBarStyle.values.length - 1)],
      moreTabLayout: MoreTabLayout.values[moreTabLayoutIndex],
      locale: locale,
      quickActionShortcuts: quickActionShortcuts,
      addMenuActions: addMenuActions,
      textSizeLevel: textSizeLevel.clamp(1, 5),
    );
  }

  /// Persists the text size multiplier level (1 to 5).
  Future<void> setTextSizeLevel(int level) async {
    final clamped = level.clamp(1, 5);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.textSizeLevel, clamped);
    state = AsyncData(state.requireValue.copyWith(textSizeLevel: clamped));
  }

  /// Persists the Quick Actions grid order/membership (nav-bar long-press).
  Future<void> setQuickActionShortcuts(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(PrefsKeys.quickActionShortcuts, ids);
    state = AsyncData(state.requireValue.copyWith(quickActionShortcuts: ids));
  }

  /// Persists the Add menu order/membership (FAB long-press).
  Future<void> setAddMenuActions(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(PrefsKeys.addMenuActions, ids);
    state = AsyncData(state.requireValue.copyWith(addMenuActions: ids));
  }

  Future<void> setDefaultAccountId(String? id) async {
    final prefs = await SharedPreferences.getInstance();
    if (id == null) {
      await prefs.remove(PrefsKeys.defaultAccountId);
    } else {
      await prefs.setString(PrefsKeys.defaultAccountId, id);
    }
    final cur = state.requireValue;
    state = AsyncData(
      SettingsState(
        themeMode: cur.themeMode,
        themeVariant: cur.themeVariant,
        currency: cur.currency,
        dateFormat: cur.dateFormat,
        userName: cur.userName,
        swipeMode: cur.swipeMode,
        biometricsEnabled: cur.biometricsEnabled,
        numberSystem: cur.numberSystem,
        defaultAccountId: id,
        privacyMode: cur.privacyMode,
        navBarStyle: cur.navBarStyle,
        moreTabLayout: cur.moreTabLayout,
        locale: cur.locale,
        quickActionShortcuts: cur.quickActionShortcuts,
        addMenuActions: cur.addMenuActions,
        textSizeLevel: cur.textSizeLevel,
      ),
    );
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(PrefsKeys.language, locale.languageCode);
    AppLocale.current = locale;
    // The phone lists Kuber's notification categories in this language too.
    NotificationService().registerChannels(locale).ignore();
    state = AsyncData(state.requireValue.copyWith(locale: locale));
  }

  Future<void> setNavBarStyle(NavBarStyle style) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.navBarStyle, style.index);
    state = AsyncData(state.requireValue.copyWith(navBarStyle: style));
  }

  Future<void> setMoreTabLayout(MoreTabLayout layout) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.moreTabLayout, layout.index);
    state = AsyncData(state.requireValue.copyWith(moreTabLayout: layout));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.themeMode, mode.index);
    state = AsyncData(state.requireValue.copyWith(themeMode: mode));
    _syncWidgetsForTheme();
  }

  Future<void> setThemeVariant(ThemeVariant variant) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.themeVariant, variant.index);
    state = AsyncData(state.requireValue.copyWith(themeVariant: variant));
    _syncWidgetsForTheme();
  }

  /// PRO-GATE: reverts a free user off a Pro accent family back to Kuber
  /// Signature. Called when entitlement drops (a Pro user who selected an accent
  /// family, then lapsed / had their trial end / was Force-Free'd in debug).
  /// Signature and the light/dark mode are always free, so mode is untouched.
  /// No-op when the user has Pro access or is already on Signature.
  Future<void> reconcileThemeEntitlement({required bool hasProAccess}) async {
    final cur = state.valueOrNull;
    if (cur == null) return;
    if (hasProAccess || cur.themeVariant == ThemeVariant.signature) return;
    await setThemeVariant(ThemeVariant.signature);
  }

  Timer? _widgetSyncDebounce;

  /// Pushes the new palette to the native home-screen widgets shortly after a
  /// theme change so they re-tint within ~2s. Debounced: the Theme sheet is
  /// built for tapping through families back to back, and a full syncAll
  /// (all-transactions scan + chart bitmap renders) per tap would stack up on
  /// the UI isolate right while the whole app is re-theming. Only the last
  /// selection within the window triggers a sync.
  void _syncWidgetsForTheme() {
    _widgetSyncDebounce?.cancel();
    _widgetSyncDebounce = Timer(const Duration(milliseconds: 800), () {
      ref.read(widgetSyncServiceProvider).syncAll().catchError((Object e) {
        debugPrint('Kuber: widget sync after theme change failed: $e');
      });
    });
  }

  /// Also switches the number format to match (lakh for rupees, standard
  /// otherwise); the user can still change it afterwards. "Automatic"
  /// already follows the currency, so it is left alone.
  Future<void> setCurrency(String currency) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(PrefsKeys.currency, currency);
    var system = state.requireValue.numberSystem;
    if (system != NumberSystem.automatic) {
      system = currency == 'INR' ? NumberSystem.indian : NumberSystem.international;
      await prefs.setInt(PrefsKeys.numberSystem, system.index);
    }
    state = AsyncData(state.requireValue.copyWith(currency: currency, numberSystem: system));
  }

  Future<void> setDateFormat(String format) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('date_format', format);
    state = AsyncData(state.requireValue.copyWith(dateFormat: format));
  }

  Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(PrefsKeys.userName, name);
    state = AsyncData(state.requireValue.copyWith(userName: name));
  }

  Future<void> setSwipeMode(SwipeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.swipeMode, mode.index);
    state = AsyncData(state.requireValue.copyWith(swipeMode: mode));
  }

  Future<void> setBiometricsEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.biometricsEnabled, enabled);
    state = AsyncData(state.requireValue.copyWith(biometricsEnabled: enabled));
  }

  Future<void> setThresholds(double floor, double ceiling) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(PrefsKeys.thresholdFloor, floor);
    await prefs.setDouble(PrefsKeys.thresholdCeiling, ceiling);
    state = AsyncData(
      state.requireValue.copyWith(
        thresholdFloor: floor,
        thresholdCeiling: ceiling,
      ),
    );
  }

  Future<void> togglePrivacyMode() async {
    final prefs = await SharedPreferences.getInstance();
    final next = !state.requireValue.privacyMode;
    await prefs.setBool(PrefsKeys.privacyMode, next);
    state = AsyncData(state.requireValue.copyWith(privacyMode: next));
  }

  Future<void> setNumberSystem(NumberSystem system) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PrefsKeys.numberSystem, system.index);
    state = AsyncData(state.requireValue.copyWith(numberSystem: system));
  }

  Future<void> setShowCurrencyCode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(PrefsKeys.showCurrencyCode, value);
    state = AsyncData(state.requireValue.copyWith(showCurrencyCode: value));
  }

  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
