import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final infoSeenProvider = AsyncNotifierProvider.family<InfoSeenNotifier, bool, String>(
  InfoSeenNotifier.new,
);

class InfoSeenNotifier extends FamilyAsyncNotifier<bool, String> {
  @override
  // v7.1.1: "How it works" no longer opens by itself on a screen's first
  // visit (accounts, categories, tags, budgets, recurring, ledger, loans,
  // investments); the "i" in the app bar still opens it. Every screen keys
  // its auto-open off this value, so reporting "seen" turns them all off.
  // To bring it back: `return prefs.getBool(arg) ?? false;`.
  Future<bool> build(String arg) async => true;

  Future<void> markSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(arg, true);
    state = const AsyncData(true);
  }
}
