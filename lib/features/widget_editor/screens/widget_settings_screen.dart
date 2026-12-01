import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/home_widget_bridge.dart';
import '../../../core/services/widget_sync_plan.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../../shared/widgets/kuber_app_bar.dart';
import '../../../shared/widgets/kuber_form_widgets.dart';
import '../../../shared/widgets/kuber_list.dart';
import '../../../shared/widgets/kuber_segmented_control.dart';
import '../../../shared/widgets/kuber_shape_loader.dart';
import '../../accounts/data/account.dart';
import '../../accounts/providers/account_provider.dart';
import '../../settings/providers/settings_provider.dart' show formatterProvider;
import '../../widgets_gallery/data/widget_catalog.dart';
import '../widgets/widget_settings_preview.dart';
import '../../../shared/widgets/kuber_ink_well.dart';
import '../../../core/motion/pressable.dart';

/// The one settings screen for every home-screen widget (v7.1.0 board F17),
/// shown inside the native `WidgetSettingsActivity` when a widget is placed
/// ("Add widget") and from long press > Widget settings ("Save"). Options are
/// handed back as JSON ([WidgetOptions]) and stored natively per widget id.
class WidgetSettingsScreen extends ConsumerStatefulWidget {
  const WidgetSettingsScreen({super.key, required this.widgetId});

  final int widgetId;

  @override
  ConsumerState<WidgetSettingsScreen> createState() => _WidgetSettingsScreenState();
}

class _WidgetSettingsScreenState extends ConsumerState<WidgetSettingsScreen> {
  Map<String, dynamic>? _info;
  bool _loaded = false;
  WidgetOptions _opts = const WidgetOptions();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final info = await WidgetSettingsBridge.info();
    if (!mounted) return;
    setState(() {
      _info = info;
      _loaded = true;
      _opts = WidgetOptions.decode(info?['config'] as String?);
    });
  }

  String get _kind => (_info?['kind'] as String?) ?? '';
  bool get _editing => _info?['editing'] == true;
  bool get _wallpaperOk => ((_info?['sdk'] as int?) ?? 0) >= 31;

  void _set(WidgetOptions o) => setState(() => _opts = o);

  Future<void> _save() => WidgetSettingsBridge.confirm(_opts.encode());

  String _name(AppLocalizations l) {
    final spec = specById(_kind);
    return spec == null ? '' : widgetName(l, spec.kind);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final canSave = _loaded && _info != null &&
        !(_kind == 'account_balance' && _opts.accountId == null);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) WidgetSettingsBridge.cancel();
      },
      child: Scaffold(
        backgroundColor: cs.surface,
        body: SafeArea(
          child: Column(
            children: [
              KuberAppBar(
                title: _name(l),
                showBack: true,
                closeIcon: true,
                showBrand: false,
                onBack: WidgetSettingsBridge.cancel,
                actions: [
                  TextButton(
                    onPressed: canSave ? _save : null,
                    child: Text(_editing ? l.wdgSetSave : l.wdgSetAdd),
                  ),
                ],
              ),
              Expanded(
                child: !_loaded
                    ? const Center(child: KuberShapeLoader(size: 40))
                    : _info == null
                        ? const SizedBox.shrink()
                        : _body(context, l),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l) {
    final fmt = ref.watch(formatterProvider);
    final mask = '${fmt.symbol} ••••';
    final modes = [
      (WidgetColorMode.app, l.wdgModeApp),
      if (_wallpaperOk) (WidgetColorMode.wallpaper, l.wdgModeWall),
      (WidgetColorMode.light, l.wdgModeLight),
      (WidgetColorMode.dark, l.wdgModeDark),
    ];
    Widget section(String title, Widget child, {Widget? trailing}) => Padding(
          padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              KuberSectionHeader(title: title, trailing: trailing),
              child,
            ],
          ),
        );
    return ListView(
      padding: const EdgeInsets.fromLTRB(KuberSpace.lg, KuberSpace.sm, KuberSpace.lg, KuberSpace.xl),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
          child: WidgetSettingsPreview(kind: _kind, options: _opts),
        ),
        ..._specific(context, l),
        section(
          l.wdgSetColours,
          Wrap(
            spacing: KuberSpace.sm,
            runSpacing: KuberSpace.sm,
            children: [
              for (final (m, label) in modes)
                _ModeCard(
                  label: label,
                  mode: m,
                  selected: _opts.mode == m,
                  onTap: () => _set(_opts.copyWith(mode: m)),
                ),
            ],
          ),
        ),
        section(
          l.wdgSetBackground,
          Slider(
            value: _opts.opacity.toDouble(),
            min: 0,
            max: 100,
            divisions: 10,
            label: '${_opts.opacity} %',
            onChanged: (v) => _set(_opts.copyWith(opacity: v.round())),
          ),
          trailing: Text('${_opts.opacity} %',
              style: Theme.of(context).textTheme.labelLarge!
                  .copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ),
        if (!const {'sms_badge', 'quick_actions', 'notes', 'ask_kuber', 'voice_add', 'quick_add'}.contains(_kind))
          KuberSwitchRow(
            icon: Icons.visibility_off_outlined,
            name: l.wdgSetHide,
            sub: l.wdgSetHideSub(mask),
            value: _opts.hide,
            onChanged: (v) => _set(_opts.copyWith(hide: v)),
          ),
      ],
    );
  }

  Map<String, String> _buttonLabels(AppLocalizations l) => {
        'add': l.wdgBtnAdd,
        'voice': l.wdgBtnVoice,
        'recurring': l.wdgBtnRecurring,
        'loan': l.wdgBtnLoan,
        'invest': l.wdgBtnInvest,
        'lend': l.wdgBtnLend,
        'ask': l.wdgBtnAsk,
        'calc': l.wdgBtnCalc,
        'notes': l.wdgBtnNotes,
        'sms': l.wdgBtnSms,
      };

  List<Widget> _specific(BuildContext context, AppLocalizations l) {
    Widget section(String title, Widget child, {Widget? trailing}) => Padding(
          padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [KuberSectionHeader(title: title, trailing: trailing), child],
          ),
        );
    switch (_kind) {
      case 'monthly_net':
        return [
          section(
            l.wdgSetPeriod,
            KuberSegmentedControl<String>(
              values: const ['month', 'week'],
              labels: [l.wdgPeriodMonth, l.wdgPeriodWeek],
              selected: _opts.period,
              onSelected: (v) => _set(_opts.copyWith(period: v)),
            ),
          ),
        ];
      case 'trends':
        return [
          section(
            l.wdgSetStartOn,
            KuberSegmentedControl<String>(
              values: const ['7D', '4W', '6M'],
              labels: const ['7D', '4W', '6M'],
              selected: _opts.range,
              onSelected: (v) => _set(_opts.copyWith(range: v)),
            ),
          ),
        ];
      case 'account_balance':
        return [section(l.wdgSetAccount, _accounts(context, l))];
      case 'quick_actions':
        return [_quickButtons(context, l)];
    }
    return const [];
  }

  Widget _accounts(BuildContext context, AppLocalizations l) {
    final cs = Theme.of(context).colorScheme;
    final async = ref.watch(allAccountsProvider);
    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(KuberSpace.lg),
        child: Center(child: KuberShapeLoader(size: 32)),
      ),
      error: (_, _) => Text(l.wdgCantLoadLong, style: TextStyle(color: cs.error)),
      data: (all) {
        final accounts = all.where((a) => !a.isDisabled).toList();
        if (accounts.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(KuberSpace.lg),
            child: Text(l.wdgSetNoAccounts, style: TextStyle(color: cs.onSurfaceVariant)),
          );
        }
        return KuberGroup(children: [
          for (final a in accounts)
            KuberListRow(
              leading: Icon(_accountIcon(a), color: cs.onSurfaceVariant),
              title: a.name,
              selected: _opts.accountId == a.id.toString(),
              trailing: _opts.accountId == a.id.toString()
                  ? Icon(Icons.check, color: cs.onSecondaryContainer)
                  : null,
              onTap: () => _set(_opts.copyWith(accountId: a.id.toString())),
            ),
        ]);
      },
    );
  }

  IconData _accountIcon(Account a) => a.isCreditCard
      ? Icons.credit_card
      : a.isOverdraft
          ? Icons.request_quote_rounded
          : Icons.account_balance_outlined;

  Widget _quickButtons(BuildContext context, AppLocalizations l) {
    final cs = Theme.of(context).colorScheme;
    final labels = _buttonLabels(l);
    final picked = _opts.buttons;
    void toggle(String id) {
      final next = [...picked];
      if (next.contains(id)) {
        if (next.length > 1) next.remove(id);
      } else if (next.length < kMaxQuickButtons) {
        next.add(id);
      }
      _set(_opts.copyWith(buttons: next));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: KuberSpace.sectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KuberSectionHeader(
            title: l.wdgSetButtons,
            trailing: Text(l.wdgSetButtonsCount('${picked.length}'),
                style: Theme.of(context).textTheme.labelLarge!.copyWith(color: cs.onSurfaceVariant)),
          ),
          KuberGroup(children: [
            for (final id in kQuickButtonIds)
              KuberListRow(
                leading: Checkbox(
                  value: picked.contains(id),
                  onChanged: (picked.contains(id) || picked.length < kMaxQuickButtons)
                      ? (_) => toggle(id)
                      : null,
                ),
                title: labels[id] ?? id,
                trailing: picked.contains(id)
                    ? Text('${picked.indexOf(id) + 1}',
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(color: cs.onSurfaceVariant))
                    : null,
                minHeight: 56,
                onTap: () => toggle(id),
              ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(KuberSpace.xs, KuberSpace.sm, KuberSpace.xs, 0),
            child: Text(l.wdgSetButtonsHint,
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: cs.onSurfaceVariant)),
          ),
        ],
      ),
    );
  }
}

/// One of the four colour choices: a swatch of the scheme and its name.
class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.label,
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final WidgetColorMode mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sw = WidgetPreviewScheme.of(context, mode);
    final w = (MediaQuery.sizeOf(context).width - 2 * KuberSpace.lg - KuberSpace.sm) / 2;
    return SizedBox(
      width: w,
      child: Pressable(
        kind: PressKind.card,
        child: Material(
          color: selected ? cs.secondaryContainer : cs.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: KuberShape.cardR,
            side: BorderSide(
              color: selected ? cs.primary : cs.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: KuberInkWell(
            borderRadius: KuberShape.cardR,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(KuberSpace.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: sw.surface,
                      borderRadius: BorderRadius.circular(KuberShape.medium),
                      border: Border.all(color: cs.outlineVariant),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (final c in [sw.primary, sw.income, sw.expense])
                          Container(
                            width: 12,
                            height: 12,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: KuberSpace.sm),
                  Text(
                    label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: selected ? cs.onSecondaryContainer : cs.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
