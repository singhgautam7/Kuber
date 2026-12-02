import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/motion/motion.dart';
import 'package:kuber/shared/widgets/kuber_button_group.dart';

// Add Transaction crashed switching to Income / Transfer: the collapsed type
// selector owns a press controller and a width controller, which a
// SingleTickerProviderStateMixin cannot vsync both of.
void main() {
  testWidgets('press, then select, in the collapsed layout at Expressive', (t) async {
    var sel = 'expense';
    await t.pumpWidget(MaterialApp(
      home: MotionScope(
        level: MotionLevel.expressive,
        systemOff: false,
        child: Scaffold(
          body: SizedBox(
            width: 220, // tight enough to collapse
            child: StatefulBuilder(
              builder: (context, set) => KuberButtonGroup<String>(
                collapseToIcons: true,
                selected: sel,
                onChanged: (v) => set(() => sel = v),
                options: const [
                  KuberButtonOption(value: 'expense', label: 'Expense', icon: Icons.north_east),
                  KuberButtonOption(value: 'income', label: 'Income', icon: Icons.south_west),
                  KuberButtonOption(value: 'transfer', label: 'Transfer', icon: Icons.swap_horiz),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
    await t.tap(find.byIcon(Icons.south_west));
    await t.pumpAndSettle();
    await t.tap(find.byIcon(Icons.swap_horiz));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(sel, 'transfer');
  });
}
