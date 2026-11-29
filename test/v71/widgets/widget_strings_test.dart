import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:kuber/core/services/widget_sync_service.dart';
import 'package:kuber/l10n/app_localizations.dart';

void main() {
  final strings = [
    for (final l in AppLocalizations.supportedLocales)
      (l, WidgetSyncService.widgetStrings(lookupAppLocalizations(l))),
  ];

  test('every label Flutter sends has a native fallback resource, and the reverse', () {
    final kt = File('android/app/src/main/kotlin/com/grs/kuber/widgets/WidgetStringRes.kt').readAsStringSync();
    final native = RegExp(r'"(\w+)" to R\.string').allMatches(kt).map((m) => m.group(1)!).toSet();
    expect(native, strings.first.$2.keys.toSet());
  });

  test('labels are filled in every app language and carry no em dash', () {
    for (final (l, map) in strings) {
      for (final e in map.entries) {
        expect(e.value.trim(), isNotEmpty, reason: '${l.languageCode} ${e.key}');
        expect(e.value, isNot(contains('—')), reason: '${l.languageCode} ${e.key}');
      }
    }
    expect(strings.map((s) => s.$1.languageCode).toSet(), containsAll(['en', 'hi', 'ta']));
    expect(const Locale('en').languageCode, 'en');
  });

  test('placeholders survive for native to fill', () {
    final en = strings.firstWhere((s) => s.$1.languageCode == 'en').$2;
    expect(en['netTitle'], contains('{month}'));
    expect(en['smsToReview'], contains('{n}'));
    expect(en['owedLimit'], contains('{amount}'));
    expect(en['more'], contains('{n}'));
  });
}
