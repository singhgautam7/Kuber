class PrefsKeys {
  static const onboarded = 'kuber_onboarded';
  static const tutorialComplete = 'tutorial_complete';
  static const onboardingTutorialNudgePending =
      'kuber_onboarding_tutorial_nudge_pending';
  static const advancedSetupCompleted = 'kuber_advanced_setup_completed';
  static const userName = 'kuber_user_name';
  static const currency = 'currency';
  static const themeMode = 'theme_mode';
  // Index into ThemeVariant. A new key since the M3 redesign replaced the
  // seven Vault families with Signature + Mull's families: an old index would
  // point at the wrong family, so pre-redesign installs start on Signature.
  static const themeVariant = 'theme_family_v2';
  static const themeAmoled = 'theme_amoled';
  static const themeDynamicColor = 'theme_dynamic_color';
  static const textSizeLevel = 'kuber_text_size_level';
  static const swipeMode = 'swipe_mode';
  static const biometricsEnabled = 'biometrics_enabled';
  static const numberSystem = 'number_system';
  static const language = 'kuber_language';

  // Quick Actions (nav-bar long-press) + Add menu (FAB long-press) shortcuts.
  // Each is a List<String> of ids; order = display order in the grid / list.
  static const quickActionShortcuts = 'quick_action_shortcuts';
  static const addMenuActions = 'add_menu_actions';

  // Rate the app sheet: cold starts so far, "never again" and "tapped Rate".
  // Not part of any backup.
  static const ratePromptLaunchCount = 'kuber_rate_prompt_launch_count';
  static const ratePromptDone = 'kuber_rate_prompt_done';
  static const rateTapped = 'kuber_rate_tapped';

  // Migration Keys
  static const migratedTxnLinkedRuleV1 = 'kuber_migrated_txn_linked_rule_v1';
  static const migratedSeedLedgerCategoryV1 =
      'kuber_migrated_seed_ledger_category_v1';
  static const migratedSeedLoanInvestmentCategoryV1 =
      'kuber_migrated_seed_loan_investment_category_v1';
  static const migratedAttachmentsV1 = 'kuber_migrated_attachments_tags_v1';
  static const migratedCashGreenV1 = 'kuber_migrated_cash_green_v1';
  static const migratedRecurringIntervalV1 = 'kuber_migrated_recurring_interval_v1';
  /// vNext money schedules migration (VNextMigration). Also re-run after
  /// every JSON restore regardless of this flag.
  /// Settings: show the currency code instead of the symbol.
  static const showCurrencyCode = 'kuber_show_currency_code';
  static const migratedVNextV1 = 'kuber_migrated_vnext_v1b';
  /// Last VNextMigration report line (Dev tools > Background tasks).
  static const vnextMigrationReport = 'kuber_vnext_migration_report';
  static const migratedSuggestionBackfillV1 =
      'kuber_migrated_suggestion_backfill_v1';
  static const migratedStoriesPositionV2 = 'kuber_migrated_stories_position_v2';
  static const migratedStoryResetV1 = 'kuber_migrated_story_reset_v1';
  static const migratedMoreLayoutClassicV1 =
      'kuber_migrated_more_layout_classic_v1';

  // Info Seen Keys
  static const seenInfoAccounts = 'seen_info_accounts';
  static const seenInfoCategories = 'seen_info_categories';
  static const seenInfoTags = 'seen_info_tags';
  static const seenInfoBudgets = 'seen_info_budgets';
  static const seenInfoRecurring = 'seen_info_recurring';
  static const seenInfoLedger = 'seen_info_ledger';
  static const seenInfoLoans = 'seen_info_loans';
  static const seenInfoInvestments = 'seen_info_investments';

  // Quick Add
  static const defaultAccountId = 'kuber_default_account_id';

  // More search: recent searches, newest first.
  static const moreSearchRecent = 'kuber_more_search_recent';

  // Privacy
  static const privacyMode = 'kuber_privacy_mode';

  // Analytics thresholds
  static const thresholdFloor = 'kuber_threshold_floor';
  static const thresholdCeiling = 'kuber_threshold_ceiling';
  static const navBarStyle = 'nav_bar_style';
  static const moreTabLayout = 'more_tab_layout';

  // Analytics filter
  static const analyticsFilterType = 'kuber_analytics_filter_type';
  static const analyticsFilterFrom = 'kuber_analytics_filter_from';
  static const analyticsFilterTo = 'kuber_analytics_filter_to';

  // Notifications
  static const notificationPermissionAsked =
      'kuber_notification_permission_asked';

  // Stories
  static const lastStoryGenerationDate = 'kuber_last_story_generation_date';
  static const welcomeStoryGenerated = 'kuber_welcome_story_generated';

  // Kuber Notes
  static const notesOnboardingSeen = 'notes_onboarding_seen';
  static const notesViewMode = 'notes_view_mode'; // 'list' | 'grid'
  static const notesBiometricRequired = 'kuber_notes_biometric_required';

  // Kuber Cards
  static const cardsViewMode = 'kuber_cards_view_mode'; // 'card' | 'list'
  static const cardsSort =
      'kuber_cards_sort'; // 'recent' | 'oldest' | 'nickname'

  // Upcoming Events widget migration (one-time Recurring widget replacement)
  static const upcomingEventsWidgetMigrated =
      'kuber_upcoming_events_widget_migrated_v1';

  // Kuber Pro — last-known Play Billing prices (JSON), for offline paywall
  static const cachedProPrices = 'cached_pro_prices_v1';

  // Kuber Pro — promo campaign remote config
  static const promoConfigCached = 'kuber_promo_config_cached';

  /// When Play first confirmed no active Pro subscription (ms since epoch).
  /// Cleared whenever one is seen again. See PurchaseService.checkForLapse.
  static const proMissingSince = 'kuber_pro_missing_since';
  static const promoConfigFetchedAt = 'kuber_promo_config_fetched_at';
  static const promoBannerSessionDismissed =
      'kuber_promo_banner_session_dismissed';

  // Kuber Pro — Ask Kuber weekly free-tier counter. The full key appends the
  // ISO week, e.g. `ask_kuber_messages_week_2026-W28`, so it resets weekly
  // with no cleanup job.
  static const askKuberWeekPrefix = 'ask_kuber_messages_week_';

  // Kuber Pro — SMS Import weekly free-tier counter. Anchored 7-day window: the
  // first counted import stamps `windowStart`; `windowCount` accumulates until
  // the window lapses (now - windowStart >= 7d), then re-anchors on the next
  // import. Self-resetting, no cleanup job. See sms_import/data/sms_import_usage.dart.
  static const smsImportWindowStart = 'sms_import_window_start';
  static const smsImportWindowCount = 'sms_import_window_count';

  // Kuber Pro — DEBUG-ONLY entitlement override (Settings > Developer >
  // Entitlement Override). Only ever read/written under kDebugMode; the code
  // path is tree-shaken out of release builds. Never present in production.
  static const debugEntitlementOverride = 'debug_entitlement_override';

  // Home v2 (specs/home-v2/plan.md). `homeLayout` is the cohort: written once
  // on the first launch of the Home v2 build and never changed by the app
  // afterwards (except by a backup restore that brings its own Home layout).
  // Every other key is only read or written for the v2 cohort.
  static const homeLayout = 'home_layout';
  static const homeV2InstalledAt = 'home_v2_installed_at';
  static const homeV2SeededAccountIds = 'home_v2_seeded_account_ids';
  static const homeV2Widgets = 'home_v2_widgets';
  static const homeV2BalanceSet = 'home_v2_balance_set';
  static const homeV2SmsRequested = 'home_v2_sms_requested';
  static const homeV2AskOpened = 'home_v2_ask_opened';
  static const homeV2VoiceUsed = 'home_v2_voice_used';
  static const gsGraduatedAt = 'home_v2_gs_graduated_at';
  static const gsGraduationReason = 'home_v2_gs_graduation_reason';
  static const gsFirstShownAt = 'home_v2_gs_first_shown_at';
  static const gsSuccessShown = 'home_v2_gs_success_shown';
  static const settingHomeGetStarted = 'home_v2_setting_get_started';
  static const settingHomeSuggestions = 'home_v2_setting_suggestions';
  static const sgInstances = 'home_v2_sg_instances';
  static const sgLastNewShownDay = 'home_v2_sg_last_new_shown_day';
  static const sgLastDismissAt = 'home_v2_sg_last_dismiss_at';
  static const sgTypeSuppressedUntil = 'home_v2_sg_type_suppressed_until';

  // Home v3.3 (specs/home-v3.3/plan.md). Update migration: version run last
  // and the last failure (kept for support, cleared on success).
  static const homeMigrationVersion = 'home_migration_version';
  static const homeMigrationError = 'home_migration_error';
  // Why Kuber tour: reached page 5 at (ISO time), and the Home card closed.
  static const tourSeenAt = 'tour_seen_at';
  static const tourCardDismissed = 'tour_card_dismissed';
  // Intro cards in the suggestion slot (tapped or closed): Quick Add, then
  // SMS import.
  static const introQuickAddDone = 'intro_quick_add_done';
  static const introSmsDone = 'intro_sms_done';
  // Picks from the old "What do you want to track?" welcome page (removed
  // 2026-11); still read so earlier picks keep their cards first.
  static const trackingChoices = 'home_v3_tracking_choices';
  // Upcoming events: 'list' | 'calendar' (upcoming-calendar-v1).
  static const upcomingEventsView = 'upcoming_events_view';
  // Theme surfaces (theme-surfaces-v1). Pure black keeps `themeAmoled`.
  // Data responsibility page: when it was accepted, and its wording version.
  static const dataTermsAcceptedAt = 'data_terms_accepted_at';
  static const dataTermsVersion = 'data_terms_version';

  static const themeExpressive = 'theme_expressive';
  static const themeSurfacesMigrated = 'theme_surfaces_migrated_v1';

  // v7.0.0 motion: MotionPreference index (0 auto, 1 expressive, 2 subtle,
  // 3 off), the cached DeviceClass index (0 unknown) and the Haptics switch.
  static const motionPreference = 'kuber_motion_preference';
  static const motionDeviceClass = 'kuber_motion_device_class';
  static const hapticsEnabled = 'kuber_haptics_enabled';

  // v7.0.0-c: FloatingHeaderMode index (0 always, 1 scrollUp, 2 scrollStop,
  // 3 off).
  static const floatingHeader = 'kuber_floating_header';

  // v7.1.0 Configure add transaction (read once at boot, AddTxnPrefs).
  static const autofillAmount = 'kuber_autofill_amount';
  static const autofillCategory = 'kuber_autofill_category';
  static const autofillAccount = 'kuber_autofill_account';
  static const autofillNote = 'kuber_autofill_note';
  static const autofillTags = 'kuber_autofill_tags';
  static const quickAmountsVisible = 'kuber_quick_amounts_visible';
  static const quickAmounts = 'kuber_quick_amounts'; // signed ints as strings

  // v7.1.0: the one-time "New" badge on Voice add in the + menu.
  static const voiceAddBadgeSeen = 'kuber_voice_add_badge_seen';
  // Shake to add transaction (Android, default off). Read once at boot.
  static const shakeToAdd = 'kuber_shake_to_add';
  static const shakeVibration = 'kuber_shake_vibration';
}
