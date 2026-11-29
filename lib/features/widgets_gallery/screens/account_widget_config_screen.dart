import 'package:flutter/widgets.dart';

import '../../widget_editor/screens/widget_settings_screen.dart';

/// Kept so the router (`/widget-config/...`) needs no change: every widget now
/// opens the one settings screen, [WidgetSettingsScreen].
class AccountWidgetConfigScreen extends StatelessWidget {
  const AccountWidgetConfigScreen({super.key, required this.widgetId});

  final int widgetId;

  @override
  Widget build(BuildContext context) => WidgetSettingsScreen(widgetId: widgetId);
}
