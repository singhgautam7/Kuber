import 'package:kuber/shared/widgets/kuber_search_pill.dart';
import 'package:kuber/core/utils/locale_font.dart';
import 'package:kuber/core/motion/route_styles.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_data.dart';
import '../../../shared/widgets/kuber_bottom_sheet.dart';
import '../providers/settings_provider.dart';

void showCurrencyPicker({
  required BuildContext context,
  required WidgetRef ref,
  required String currentCode,
  required Function(String) onSelected,
}) {
  final cs = Theme.of(context).colorScheme;

  showModalBottomSheet(
      sheetAnimationStyle: kuberSheetStyle(context),
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: cs.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(KuberShape.extraLarge),
      ),
    ),
    builder: (_) => _CurrencyPickerSheet(
      ref: ref,
      currentCode: currentCode,
      onSelected: onSelected,
    ),
  );
}

class _CurrencyPickerSheet extends StatefulWidget {
  final WidgetRef ref;
  final String currentCode;
  final Function(String) onSelected;

  const _CurrencyPickerSheet({
    required this.ref,
    required this.currentCode,
    required this.onSelected,
  });

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<KuberCurrency> _filtered = kCurrencies;

  /// Current + the phone's region currency, shown above the full list while
  /// not searching.
  late final List<KuberCurrency> _suggested = {
    currencyFromCode(widget.currentCode),
    ?currencyForRegion(PlatformDispatcher.instance.locale.countryCode),
  }.toList();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    final q = query.trim().toLowerCase();
    setState(() {
      _filtered = q.isEmpty
          ? kCurrencies
          : kCurrencies.where((c) => c.matches(q)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Suggested block, then the full list, as one lazily built list: only
    // the rows on screen are built (was all ~156 ListTiles on open and on
    // every keystroke, during the sheet's open animation). Bounded height
    // like the icon picker; the search is pinned so it never scrolls away.
    final lead = _searchCtrl.text.trim().isEmpty
        ? [
            _header(context, context.l10n.currencySuggested),
            for (final c in _suggested) _row(context, c),
            _header(context, context.l10n.currencyAll),
          ]
        : const <Widget>[];
    return KuberBottomSheet(
      title: context.l10n.selectCurrency,
      pinned: KuberSearchPill(
        controller: _searchCtrl,
        hint: context.l10n.currencySearchHint,
        autofocus: false,
        onChanged: _onSearch,
      ),
      // ListTile ink needs a Material between it and the sheet's background.
      child: Material(
        type: MaterialType.transparency,
        child: _filtered.isEmpty
            ? Padding(
                padding: const EdgeInsets.symmetric(vertical: KuberSpace.xl),
                child: Center(
                  child: Text(
                    context.l10n.currencyNoMatch,
                    style: localeFont(fontSize: 14, color: cs.onSurfaceVariant),
                  ),
                ),
              )
            : SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.6,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: lead.length + _filtered.length,
                  itemBuilder: (ctx, i) => i < lead.length
                      ? lead[i]
                      : _row(ctx, _filtered[i - lead.length]),
                ),
              ),
      ),
    );
  }

  Widget _header(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: KuberSpace.md, bottom: KuberSpace.xs),
    child: Text(
      text.toUpperCase(),
      style: localeFont(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.0,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );

  Widget _row(BuildContext context, KuberCurrency c) {
    final cs = Theme.of(context).colorScheme;
    final isSelected = c.code == widget.currentCode;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      leading: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? cs.secondaryContainer : cs.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(KuberShape.medium),
        ),
        child: Text(
          c.symbol,
          style: localeFont(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isSelected ? cs.primary : cs.onSurfaceVariant,
          ),
        ),
      ),
      title: Text(
        c.name,
        style: localeFont(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: cs.onSurface,
        ),
      ),
      subtitle: Text(
        c.code,
        style: localeFont(fontSize: 12, color: cs.onSurfaceVariant),
      ),
      trailing: isSelected
          ? Icon(Icons.check_rounded, color: cs.primary, size: 20)
          : null,
      onTap: () {
        widget.onSelected(c.code);
        widget.ref.read(settingsProvider.notifier).setCurrency(c.code);
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
  }
}
