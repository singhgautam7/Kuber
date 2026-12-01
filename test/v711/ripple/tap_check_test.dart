// The tap check (v7.1.1). One tap response everywhere: every tappable surface
// is a KuberInkWell (or KuberInkWell.row), AppButton, AppIconButton, or a
// shared row built on them (KuberListRow, KuberGroupRow, SettingsTile,
// KuberCard). This test scans lib/**/*.dart (not lib/l10n, not *.g.dart) and
// fails on:
//   - InkWell( and InkResponse(
//   - GestureDetector( whose own arguments include onTap: / onTapUp: / onTapDown:
//   - splashFactory:, splashColor:, highlightColor:
//
// Allowed:
//   - the definition files in [kTapAllowedFiles];
//   - a site with `// tap-exempt: <reason>` on the same line or the line
//     directly above. Reasons are the closed set [kTapReasons]:
//       chart hit zone  charts, plots, heatmaps, calendars
//       drag area       the gesture is not a tap
//       dismiss         unfocus / barrier wrappers
//       text link       inline text action with no surface
//       pin pad         keys with their own feedback
//       reference       the History row, the look everything matches
//     Anything else converts. An unknown reason is itself a violation.
//
// A coloured Container/DecoratedBox must not sit between the ink and its
// Material: use KuberInkWell(material: true) inside the decoration, or Ink.
//
// Run on a subset: flutter test test/v711/ripple/tap_check_test.dart
//   --dart-define=TAP_SCOPE=lib/features/accounts,lib/features/sms_import
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const kTapAllowedFiles = <String>[
  'shared/widgets/kuber_ink_well.dart',
  'core/motion/pressable.dart',
  'shared/widgets/app_button.dart',
  'shared/widgets/app_icon_button.dart',
  'core/theme/app_theme.dart',
  'core/motion/theme_ripple.dart',
];

const kTapReasons = <String>{
  'chart hit zone',
  'drag area',
  'dismiss',
  'text link',
  'pin pad',
  'reference',
};

final _inkRe = RegExp(r'(?<![A-Za-z0-9_])(InkWell|InkResponse)\(');
final _gestureRe = RegExp(r'(?<![A-Za-z0-9_])GestureDetector\(');
final _splashRe = RegExp(r'\b(splashFactory|splashColor|highlightColor)\s*:');
final _markerRe = RegExp(r'//\s*tap-exempt:\s*(.*?)\s*$');
final _tapArgRe = RegExp(r'^(onTap|onTapUp|onTapDown)\s*:');

/// Violations in [source] (a file at [path]) as `path:line: message`.
List<String> tapViolations(String path, String source) {
  final norm = path.replaceAll('\\', '/');
  if (kTapAllowedFiles.any(norm.endsWith)) return const [];
  final lines = source.split('\n');
  final out = <String>[];

  // null: no marker, '': marker with a bad reason (already reported).
  bool exempt(int i) {
    for (final j in [i, i - 1]) {
      if (j < 0) continue;
      final m = _markerRe.firstMatch(lines[j]);
      if (m == null) continue;
      if (kTapReasons.contains(m.group(1))) return true;
      out.add('$norm:${i + 1}: unknown tap-exempt reason "${m.group(1)}"');
      return true;
    }
    return false;
  }

  for (var i = 0; i < lines.length; i++) {
    final code = lines[i].split('//').first;
    if (lines[i].trimLeft().startsWith('//')) continue;
    String? what;
    if (_inkRe.hasMatch(code)) {
      what = 'raw ${_inkRe.firstMatch(code)!.group(1)}';
    } else if (_splashRe.hasMatch(code)) {
      what = 'ink override ${_splashRe.firstMatch(code)!.group(1)}';
    } else if (_gestureRe.hasMatch(code) &&
        _gestureTaps(lines, i, _gestureRe.firstMatch(code)!.end)) {
      what = 'GestureDetector with a tap';
    }
    if (what != null && !exempt(i)) {
      out.add('$norm:${i + 1}: $what (use KuberInkWell / AppButton, or mark '
          '// tap-exempt: <reason>)');
    }
  }
  return out;
}

/// True when the GestureDetector( call starting at [line] (args begin at
/// column [col]) has an onTap/onTapUp/onTapDown argument at its own depth.
bool _gestureTaps(List<String> lines, int line, int col) {
  var depth = 1;
  String? quote;
  final arg = StringBuffer();
  for (var i = line; i < lines.length && i < line + 400; i++) {
    final s = i == line ? lines[i].substring(col) : lines[i];
    for (var k = 0; k < s.length; k++) {
      final c = s[k];
      if (quote != null) {
        if (c == '\\') {
          k++;
        } else if (c == quote) {
          quote = null;
        }
        continue;
      }
      if (c == "'" || c == '"') {
        quote = c;
      } else if (c == '/' && k + 1 < s.length && s[k + 1] == '/') {
        break;
      } else if (c == '(' || c == '[' || c == '{') {
        depth++;
      } else if (c == ')' || c == ']' || c == '}') {
        depth--;
        if (depth == 0) return _tapArgRe.hasMatch(arg.toString().trim());
      } else if (depth == 1) {
        if (c == ',') {
          if (_tapArgRe.hasMatch(arg.toString().trim())) return true;
          arg.clear();
          continue;
        }
        arg.write(c);
      }
    }
    if (depth == 1) arg.write(' ');
  }
  return false;
}

List<String> scanLib(Directory lib, {List<String> scope = const []}) {
  final out = <String>[];
  final files = lib
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .map((f) => f.path.replaceAll('\\', '/'))
      .where((p) => !p.contains('/lib/l10n/') && !p.startsWith('lib/l10n/'))
      .where((p) => !p.endsWith('.g.dart'))
      .toList()
    ..sort();
  for (final p in files) {
    final rel = p.substring(p.indexOf('lib/'));
    if (scope.isNotEmpty && !scope.any(rel.startsWith)) continue;
    out.addAll(tapViolations(rel, File(p).readAsStringSync()));
  }
  return out;
}

void main() {
  group('tapViolations', () {
    const p = 'lib/features/x/a.dart';

    test('flags a raw InkWell, GestureDetector tap and splashColor', () {
      expect(tapViolations(p, 'child: InkWell(onTap: f, child: c)'),
          hasLength(1));
      expect(tapViolations(p, 'GestureDetector(\n  onTap: f,\n  child: c)'),
          hasLength(1));
      expect(
          tapViolations(p, 'GestureDetector(\n  onTapUp: (d) {},\n  child: c)'),
          hasLength(1));
      expect(tapViolations(p, 'Theme(data: d.copyWith(splashColor: c))'),
          hasLength(1));
      expect(tapViolations(p, 'InkResponse(onTap: f)'), hasLength(1));
    });

    test('does not flag KuberInkWell, drag-only detectors or comments', () {
      expect(tapViolations(p, 'KuberInkWell(onTap: f, child: c)'), isEmpty);
      expect(tapViolations(p, 'KuberInkWell.row(onTap: f, child: c)'),
          isEmpty);
      expect(
          tapViolations(
              p, 'GestureDetector(\n  onPanUpdate: g,\n  child: Foo(onTap: f))'),
          isEmpty);
      expect(tapViolations(p, '// InkWell( is gone\n/// InkWell('), isEmpty);
    });

    test('a valid marker (same line or line above) passes', () {
      expect(
          tapViolations(p,
              '// tap-exempt: chart hit zone\nGestureDetector(onTap: f)'),
          isEmpty);
      expect(
          tapViolations(
              p, 'InkWell(onTap: f) // tap-exempt: text link'),
          isEmpty);
    });

    test('a marker with an unknown reason fails', () {
      final v = tapViolations(
          p, '// tap-exempt: looks nicer\nGestureDetector(onTap: f)');
      expect(v, hasLength(1));
      expect(v.single, contains('unknown tap-exempt reason'));
    });

    test('definition files are allowed', () {
      expect(
          tapViolations('lib/shared/widgets/kuber_ink_well.dart',
              'InkWell(onTap: f)'),
          isEmpty);
    });
  });

  test('lib/ has no raw taps', () {
    const scope = String.fromEnvironment('TAP_SCOPE');
    final v = scanLib(Directory('lib'),
        scope: scope.isEmpty ? const [] : scope.split(','));
    for (final line in v) {
      // ignore: avoid_print
      print(line);
    }
    expect(v, isEmpty, reason: '${v.length} tap violations (listed above)');
  });
}
