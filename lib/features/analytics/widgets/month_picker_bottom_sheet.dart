import 'package:kuber/core/utils/locale_font.dart';
import '../../../core/motion/pressable.dart';
import 'package:kuber/core/theme/app_theme.dart';
import 'package:kuber/core/utils/l10n_ext.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../shared/widgets/kuber_ink_well.dart';

class MonthPickerBottomSheet extends StatefulWidget {
  final DateTime initialDate;
  final ValueChanged<DateTime> onMonthSelected;

  const MonthPickerBottomSheet({
    super.key,
    required this.initialDate,
    required this.onMonthSelected,
  });

  @override
  State<MonthPickerBottomSheet> createState() => _MonthPickerBottomSheetState();
}

class _MonthPickerBottomSheetState extends State<MonthPickerBottomSheet> {
  late int _selectedYear;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.initialDate.year;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(KuberShape.extraLarge),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle & Header
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.onSurfaceVariant.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(KuberShape.full),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.jumpTo,
                style: tt.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              // Year Selector
              Container(
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(
                    KuberShape.largeIncreased,
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _selectedYear--),
                      icon: Icon(
                        Icons.chevron_left,
                        size: 18,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      '$_selectedYear',
                      style: tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: cs.onSurface,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _selectedYear++),
                      icon: Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Months Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.8,
            ),
            itemCount: 12,
            itemBuilder: (context, index) {
              final month = index + 1;
              final date = DateTime(_selectedYear, month, 1);
              final isSelected =
                  widget.initialDate.year == _selectedYear &&
                  widget.initialDate.month == month;

              return Material(
                color: isSelected
                    ? cs.primary.withValues(alpha: 0.1)
                    : cs.surfaceContainerHigh,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    KuberShape.largeIncreased,
                  ),
                  side: isSelected
                      ? BorderSide(color: cs.primary, width: 2)
                      : BorderSide.none,
                ),
                clipBehavior: Clip.antiAlias,
                child: KuberInkWell(
                  press: PressKind.card,
                  onTap: () {
                    widget.onMonthSelected(date);
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Text(
                      DateFormat('MMM').format(date).toUpperCase(),
                      style: localeFont(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? cs.primary : cs.onSurfaceVariant,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
