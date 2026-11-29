import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/shared/widgets/kuber_marquee.dart';

void main() {
  const long = 'Spent ₹12,34,567 more than last month';

  Future<void> pump(WidgetTester t, String text, {double width = 120, bool noMotion = false}) =>
      t.pumpWidget(MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: noMotion),
          child: Center(
            child: SizedBox(width: width, child: KuberMarquee(text)),
          ),
        ),
      ));

  double offset(WidgetTester t) =>
      t.widget<Transform>(find.descendant(of: find.byType(KuberMarquee), matching: find.byType(Transform)))
          .transform
          .getTranslation()
          .x;

  testWidgets('fits: a plain Text, nothing moves', (t) async {
    await pump(t, 'Same', width: 300);
    expect(find.text('Same'), findsOneWidget);
    expect(find.byType(ShaderMask), findsNothing);
  });

  testWidgets('too long: pauses, scrolls, loops twice, then rests at the start', (t) async {
    await pump(t, long);
    await t.pump(); // post-frame start
    expect(offset(t), 0);
    await t.pump(KuberMarquee.pause + const Duration(milliseconds: 50));
    await t.pump(const Duration(milliseconds: 500));
    expect(offset(t), lessThan(0), reason: 'scrolling after the pause');
    // Run both loops out (the test font is wide: about 50 s a loop here).
    for (var i = 0; i < 260; i++) {
      await t.pump(const Duration(milliseconds: 500));
    }
    expect(offset(t), 0);
    expect(t.binding.hasScheduledFrame, isFalse, reason: 'no frames once it rests');
  });

  testWidgets('Motion off: no ticker, ellipsis', (t) async {
    await pump(t, long, noMotion: true);
    await t.pump(const Duration(seconds: 3));
    expect(find.byType(ShaderMask), findsNothing);
    expect(t.widget<Text>(find.text(long)).overflow, TextOverflow.ellipsis);
  });

  testWidgets('screen readers get the whole text once', (t) async {
    final h = t.ensureSemantics();
    await pump(t, long);
    expect(find.bySemanticsLabel(long), findsOneWidget);
    h.dispose();
    await t.pump(const Duration(seconds: 150));
  });
}
