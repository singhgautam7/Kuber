import 'package:flutter/services.dart';

/// Flutter side of the native home-screen widgets (the
/// `com.grs.kuber/widgets` channel in MainActivity). Providers live in
/// `com.grs.kuber.widgets.*`; [provider] is the simple class name.
/// Every call is a no-op (false) off Android or when the channel is missing.
class HomeWidgetBridge {
  const HomeWidgetBridge._();

  static const _channel = MethodChannel('com.grs.kuber/widgets');

  static Future<bool> _call(String method, [Map<String, Object?>? args]) async {
    try {
      return await _channel.invokeMethod<bool>(method, args) ?? false;
    } catch (_) {
      return false;
    }
  }

  /// Stores [value] under [key] for the widget providers to read.
  static Future<bool> save(String key, String value) =>
      _call('save', {'key': key, 'value': value});

  /// Redraws every placed instance of [provider].
  static Future<bool> update(String provider) =>
      _call('update', {'provider': provider});

  /// True when at least one Kuber widget is on the home screen.
  static Future<bool> hasPlacedWidget() => _call('hasPlacedWidget');

  static Future<bool> isPinSupported() => _call('isPinSupported');

  /// Asks the launcher to pin [provider]. False if unsupported or the
  /// request could not be issued.
  static Future<bool> requestPin(String provider) async {
    final ok = await _call('requestPin', {'provider': provider});
    // A widget with a settings activity gets no first update from Android when
    // the launcher pins it without opening that activity (Pixel Launcher does
    // not for pin requests), so it would stay on "loading". Draw it once the
    // user has confirmed the launcher's dialog.
    if (ok) {
      for (final s in const [2, 5, 12]) {
        Future<void>.delayed(Duration(seconds: s), () => update(provider));
      }
    }
    return ok;
  }
}

/// The channel a widget settings screen uses while it runs inside the native
/// `WidgetSettingsActivity` (placement or long press > Widget settings). Only
/// answers inside that activity.
class WidgetSettingsBridge {
  const WidgetSettingsBridge._();

  static const _channel = MethodChannel('com.grs.kuber/widget_config');

  /// `{kind, provider, config (JSON string), editing, sdk, width, height}` for the
  /// widget being configured, or null when not inside the activity.
  static Future<Map<String, dynamic>?> info() async {
    try {
      final r = await _channel.invokeMethod<Map<Object?, Object?>>('info');
      return r == null ? null : Map<String, dynamic>.from(r);
    } catch (_) {
      return null;
    }
  }

  /// Saves [optionsJson] for this widget, redraws it and closes the activity.
  static Future<void> confirm(String optionsJson) async {
    try {
      await _channel.invokeMethod('confirm', {'value': optionsJson});
    } catch (_) {}
  }

  static Future<void> cancel() async {
    try {
      await _channel.invokeMethod('cancel');
    } catch (_) {}
  }
}
