import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @cancelLabel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelLabel;

  /// No description provided for @saveLabel.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLabel;

  /// No description provided for @editLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editLabel;

  /// No description provided for @deleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting...'**
  String get starting;

  /// No description provided for @yourMoneyYourRules.
  ///
  /// In en, this message translates to:
  /// **'Your money.\nYour rules.'**
  String get yourMoneyYourRules;

  /// No description provided for @onboardingPage1Description.
  ///
  /// In en, this message translates to:
  /// **'An expense manager that lives on your device. No cloud, no signup, no compromises.'**
  String get onboardingPage1Description;

  /// No description provided for @offlineFirstBadge.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE-FIRST · {version}'**
  String offlineFirstBadge(String version);

  /// No description provided for @recurringModule.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get recurringModule;

  /// No description provided for @makeItYours.
  ///
  /// In en, this message translates to:
  /// **'Make it yours.'**
  String get makeItYours;

  /// No description provided for @threeQuickChoices.
  ///
  /// In en, this message translates to:
  /// **'Three quick choices and you\'re in.'**
  String get threeQuickChoices;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'YOUR NAME'**
  String get yourName;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'CURRENCY'**
  String get currency;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'THEME'**
  String get theme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @namePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get namePlaceholder;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get nameRequired;

  /// No description provided for @nameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name must be 15 characters or fewer'**
  String get nameTooLong;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'LIGHT'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'DARK'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM'**
  String get themeSystem;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize how Kuber looks, feels and behaves for you.'**
  String get settingsSubtitle;

  /// No description provided for @profileSection.
  ///
  /// In en, this message translates to:
  /// **'PROFILE'**
  String get profileSection;

  /// No description provided for @profileDescription.
  ///
  /// In en, this message translates to:
  /// **'How Kuber knows you.'**
  String get profileDescription;

  /// No description provided for @yourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourNameLabel;

  /// No description provided for @userNameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Name updated'**
  String get userNameUpdated;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'APPEARANCE'**
  String get appearanceSection;

  /// No description provided for @appearanceDescription.
  ///
  /// In en, this message translates to:
  /// **'How Kuber looks to you.'**
  String get appearanceDescription;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Light, dark, or match your phone'**
  String get themeSubtitle;

  /// No description provided for @bottomNavLabel.
  ///
  /// In en, this message translates to:
  /// **'Bottom Navigation'**
  String get bottomNavLabel;

  /// No description provided for @bottomNavSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Standard bar or floating pill'**
  String get bottomNavSubtitle;

  /// No description provided for @moreTabLayoutLabel.
  ///
  /// In en, this message translates to:
  /// **'More Tab Layout'**
  String get moreTabLayoutLabel;

  /// No description provided for @moreTabLayoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple list or Modern hero layout'**
  String get moreTabLayoutSubtitle;

  /// No description provided for @widgetsSection.
  ///
  /// In en, this message translates to:
  /// **'WIDGETS'**
  String get widgetsSection;

  /// No description provided for @widgetsDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose what shows on Home and Analytics.'**
  String get widgetsDescription;

  /// No description provided for @homeWidgetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Home Widgets'**
  String get homeWidgetsLabel;

  /// No description provided for @homeWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} enabled · drag to reorder'**
  String homeWidgetsSubtitle(String count);

  /// No description provided for @analyticsWidgetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Analytics Widgets'**
  String get analyticsWidgetsLabel;

  /// No description provided for @analyticsWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count} enabled · drag to reorder'**
  String analyticsWidgetsSubtitle(String count);

  /// No description provided for @moneyDisplaySection.
  ///
  /// In en, this message translates to:
  /// **'MONEY DISPLAY'**
  String get moneyDisplaySection;

  /// No description provided for @moneyDisplayDescription.
  ///
  /// In en, this message translates to:
  /// **'How currency and amounts are shown across the app.'**
  String get moneyDisplayDescription;

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// No description provided for @currencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Symbol and code shown on amounts'**
  String get currencySubtitle;

  /// No description provided for @numberFormatLabel.
  ///
  /// In en, this message translates to:
  /// **'Number Format'**
  String get numberFormatLabel;

  /// No description provided for @numberFormatSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Indian (1,23,000) or International (123,000)'**
  String get numberFormatSubtitle;

  /// No description provided for @transactionsSection.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTIONS'**
  String get transactionsSection;

  /// No description provided for @transactionsDescription.
  ///
  /// In en, this message translates to:
  /// **'Your defaults when adding new entries.'**
  String get transactionsDescription;

  /// No description provided for @defaultAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Account'**
  String get defaultAccountLabel;

  /// No description provided for @defaultAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-selected when you Quick Add'**
  String get defaultAccountSubtitle;

  /// No description provided for @horizontalSwipeLabel.
  ///
  /// In en, this message translates to:
  /// **'Horizontal Swipe'**
  String get horizontalSwipeLabel;

  /// No description provided for @horizontalSwipeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What swiping left or right does'**
  String get horizontalSwipeSubtitle;

  /// No description provided for @privacySecuritySection.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY & SECURITY'**
  String get privacySecuritySection;

  /// No description provided for @privacySecurityDescription.
  ///
  /// In en, this message translates to:
  /// **'Keep your numbers private and your app locked.'**
  String get privacySecurityDescription;

  /// No description provided for @privacyModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Privacy Mode'**
  String get privacyModeLabel;

  /// No description provided for @privacyModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide all balances and amounts'**
  String get privacyModeSubtitle;

  /// No description provided for @biometricLockLabel.
  ///
  /// In en, this message translates to:
  /// **'Biometric Lock'**
  String get biometricLockLabel;

  /// No description provided for @biometricLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock with FaceID or Fingerprint'**
  String get biometricLockSubtitle;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get aboutSection;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Learn about Kuber and the person behind it.'**
  String get aboutDescription;

  /// No description provided for @aboutKuberLabel.
  ///
  /// In en, this message translates to:
  /// **'About Kuber'**
  String get aboutKuberLabel;

  /// No description provided for @aboutKuberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vision, origin, and a letter from the developer'**
  String get aboutKuberSubtitle;

  /// No description provided for @clearDefault.
  ///
  /// In en, this message translates to:
  /// **'Clear Default'**
  String get clearDefault;

  /// No description provided for @defaultAccountCleared.
  ///
  /// In en, this message translates to:
  /// **'Default account cleared'**
  String get defaultAccountCleared;

  /// No description provided for @noAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts found.'**
  String get noAccountsFound;

  /// No description provided for @biometricNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Device authentication is not available or set up'**
  String get biometricNotAvailable;

  /// No description provided for @biometricEnabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Biometric lock enabled'**
  String get biometricEnabledMsg;

  /// No description provided for @biometricDisabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Biometric lock disabled'**
  String get biometricDisabledMsg;

  /// No description provided for @updateNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Name'**
  String get updateNameTitle;

  /// No description provided for @enterNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get enterNameHint;

  /// No description provided for @saveBtn.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveBtn;

  /// No description provided for @themeLightChoice.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLightChoice;

  /// No description provided for @themeDarkChoice.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDarkChoice;

  /// No description provided for @themeSystemChoice.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystemChoice;

  /// No description provided for @themeSubtitleLight.
  ///
  /// In en, this message translates to:
  /// **'Bright surfaces, dark text'**
  String get themeSubtitleLight;

  /// No description provided for @themeSubtitleDark.
  ///
  /// In en, this message translates to:
  /// **'Black surfaces, light text'**
  String get themeSubtitleDark;

  /// No description provided for @themeSubtitleSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow your phone setting'**
  String get themeSubtitleSystem;

  /// No description provided for @navClassicChoice.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get navClassicChoice;

  /// No description provided for @navModernChoice.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get navModernChoice;

  /// No description provided for @navSubtitleClassic.
  ///
  /// In en, this message translates to:
  /// **'Standard bar'**
  String get navSubtitleClassic;

  /// No description provided for @navSubtitleModern.
  ///
  /// In en, this message translates to:
  /// **'Floating pill'**
  String get navSubtitleModern;

  /// No description provided for @navFuturisticChoice.
  ///
  /// In en, this message translates to:
  /// **'Futuristic'**
  String get navFuturisticChoice;

  /// No description provided for @navSubtitleFuturistic.
  ///
  /// In en, this message translates to:
  /// **'Label on active'**
  String get navSubtitleFuturistic;

  /// No description provided for @numFormatIndian.
  ///
  /// In en, this message translates to:
  /// **'Indian'**
  String get numFormatIndian;

  /// No description provided for @numFormatInternational.
  ///
  /// In en, this message translates to:
  /// **'International'**
  String get numFormatInternational;

  /// No description provided for @swipeChangeTabs.
  ///
  /// In en, this message translates to:
  /// **'Change tabs'**
  String get swipeChangeTabs;

  /// No description provided for @swipeRowActions.
  ///
  /// In en, this message translates to:
  /// **'Row actions'**
  String get swipeRowActions;

  /// No description provided for @swipeSubtitleChangeTabs.
  ///
  /// In en, this message translates to:
  /// **'Quickly switch between main app sections by swiping across the screen'**
  String get swipeSubtitleChangeTabs;

  /// No description provided for @swipeSubtitleRowActions.
  ///
  /// In en, this message translates to:
  /// **'Perform quick actions like edit or delete by swiping on individual history items'**
  String get swipeSubtitleRowActions;

  /// No description provided for @spentTodayInsight.
  ///
  /// In en, this message translates to:
  /// **'You spent {amount} today, which is {diff} above your 30-day daily average of {avg}'**
  String spentTodayInsight(String amount, String diff, String avg);

  /// No description provided for @weekdayPatternInsight.
  ///
  /// In en, this message translates to:
  /// **'You typically spend {highest} on {dayName} vs {median} on other days'**
  String weekdayPatternInsight(String highest, String dayName, String median);

  /// No description provided for @topCategoryInsight.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of spending goes to {catName} ({amount})'**
  String topCategoryInsight(String pct, String catName, String amount);

  /// No description provided for @categoryTrendInsight.
  ///
  /// In en, this message translates to:
  /// **'{catName} spending is {change} vs last month'**
  String categoryTrendInsight(String catName, String change);

  /// No description provided for @monthComparisonInsight.
  ///
  /// In en, this message translates to:
  /// **'Spending is {change} vs this point last month'**
  String monthComparisonInsight(String change);

  /// No description provided for @weekendVsWeekdayInsight.
  ///
  /// In en, this message translates to:
  /// **'Weekend transactions average {weekend} vs {weekday} on weekdays'**
  String weekendVsWeekdayInsight(String weekend, String weekday);

  /// No description provided for @biggestExpenseInsight.
  ///
  /// In en, this message translates to:
  /// **'{name} ({amount}) was {ratio}× your typical spend'**
  String biggestExpenseInsight(String name, String amount, String ratio);

  /// No description provided for @savingsTrendPositive.
  ///
  /// In en, this message translates to:
  /// **'You\'re saving money this month. Keep it up!'**
  String get savingsTrendPositive;

  /// No description provided for @savingsTrendInsight.
  ///
  /// In en, this message translates to:
  /// **'Savings are {change} vs last month'**
  String savingsTrendInsight(String change);

  /// No description provided for @savingsTrendDipInsight.
  ///
  /// In en, this message translates to:
  /// **'Savings dipped {change} vs last month'**
  String savingsTrendDipInsight(String change);

  /// No description provided for @recurringBurdenInsight.
  ///
  /// In en, this message translates to:
  /// **'{pct} of spending is from recurring transactions'**
  String recurringBurdenInsight(String pct);

  /// No description provided for @streakInsight.
  ///
  /// In en, this message translates to:
  /// **'{streak}-day spending-free streak before today!'**
  String streakInsight(String streak);

  /// No description provided for @spendingFasterInsight.
  ///
  /// In en, this message translates to:
  /// **'You\'re spending {weekStr}/day this week, which is {diffStr} faster than your usual {baseStr}/day'**
  String spendingFasterInsight(String weekStr, String diffStr, String baseStr);

  /// No description provided for @categoryConcentrationInsight.
  ///
  /// In en, this message translates to:
  /// **'{pctStr} of your spending ({amtStr}) goes to just 3 categories'**
  String categoryConcentrationInsight(String pctStr, String amtStr);

  /// No description provided for @loanEmiTotalInsight.
  ///
  /// In en, this message translates to:
  /// **'Loan EMIs add up to {amount} this month'**
  String loanEmiTotalInsight(String amount);

  /// No description provided for @loanPayoffCountdownInsight.
  ///
  /// In en, this message translates to:
  /// **'{name} is about {months} month{pluralSuffix} from payoff'**
  String loanPayoffCountdownInsight(
    String name,
    String months,
    String pluralSuffix,
  );

  /// No description provided for @loanInterestPaidInsight.
  ///
  /// In en, this message translates to:
  /// **'Total loan interest paid is {amount} so far'**
  String loanInterestPaidInsight(String amount);

  /// No description provided for @ledgerOutstandingInsight.
  ///
  /// In en, this message translates to:
  /// **'Open lend and borrow totals are {receive} owed to you and {owe} owed by you'**
  String ledgerOutstandingInsight(String receive, String owe);

  /// No description provided for @ledgerOldestOpenInsight.
  ///
  /// In en, this message translates to:
  /// **'{personName} has the oldest open entry at {ageDays} days'**
  String ledgerOldestOpenInsight(String personName, String ageDays);

  /// No description provided for @investmentPortfolioChangeInsight.
  ///
  /// In en, this message translates to:
  /// **'Your portfolio is {amount} versus invested value'**
  String investmentPortfolioChangeInsight(String amount);

  /// No description provided for @investmentTopPerformerInsight.
  ///
  /// In en, this message translates to:
  /// **'{name} is your top performer at {pct} gain'**
  String investmentTopPerformerInsight(String name, String pct);

  /// No description provided for @investmentPeriodInvestedInsight.
  ///
  /// In en, this message translates to:
  /// **'You invested {amount} this month'**
  String investmentPeriodInvestedInsight(String amount);

  /// No description provided for @fallbackTipInsight.
  ///
  /// In en, this message translates to:
  /// **'Start adding transactions to unlock smart insights'**
  String get fallbackTipInsight;

  /// No description provided for @fallbackTotalInsight.
  ///
  /// In en, this message translates to:
  /// **'You\'ve spent {amount} in the last 30 days'**
  String fallbackTotalInsight(String amount);

  /// No description provided for @spentLastWeek.
  ///
  /// In en, this message translates to:
  /// **'spent last week'**
  String get spentLastWeek;

  /// No description provided for @spentLastMonth.
  ///
  /// In en, this message translates to:
  /// **'spent in {month}'**
  String spentLastMonth(String month);

  /// No description provided for @spentLastYear.
  ///
  /// In en, this message translates to:
  /// **'spent in {year}'**
  String spentLastYear(String year);

  /// No description provided for @averageDay.
  ///
  /// In en, this message translates to:
  /// **'About {amount} a day on average'**
  String averageDay(String amount);

  /// No description provided for @biggestDay.
  ///
  /// In en, this message translates to:
  /// **'{day} was your biggest day at {amount}'**
  String biggestDay(String day, String amount);

  /// No description provided for @savedEarned.
  ///
  /// In en, this message translates to:
  /// **'You saved {pct}% of what you earned'**
  String savedEarned(String pct);

  /// No description provided for @biggestSingleSpend.
  ///
  /// In en, this message translates to:
  /// **'Biggest single spend was {name} on {category}'**
  String biggestSingleSpend(String name, String category);

  /// No description provided for @spentLess.
  ///
  /// In en, this message translates to:
  /// **'You spent less than before'**
  String get spentLess;

  /// No description provided for @spentMore.
  ///
  /// In en, this message translates to:
  /// **'You spent more than before'**
  String get spentMore;

  /// No description provided for @comparedTitle.
  ///
  /// In en, this message translates to:
  /// **'Compared'**
  String get comparedTitle;

  /// No description provided for @comparedLess.
  ///
  /// In en, this message translates to:
  /// **'You spent less than before'**
  String get comparedLess;

  /// No description provided for @comparedMore.
  ///
  /// In en, this message translates to:
  /// **'You spent more than before'**
  String get comparedMore;

  /// No description provided for @deltaLess.
  ///
  /// In en, this message translates to:
  /// **'{amount} less than {label}'**
  String deltaLess(String amount, String label);

  /// No description provided for @deltaMore.
  ///
  /// In en, this message translates to:
  /// **'{amount} more than {label}'**
  String deltaMore(String amount, String label);

  /// No description provided for @monthlyEmi.
  ///
  /// In en, this message translates to:
  /// **'Monthly EMI'**
  String get monthlyEmi;

  /// No description provided for @principal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get principal;

  /// No description provided for @lender.
  ///
  /// In en, this message translates to:
  /// **'Lender'**
  String get lender;

  /// No description provided for @ledgerOwesYou.
  ///
  /// In en, this message translates to:
  /// **'{person} owes you {amount}'**
  String ledgerOwesYou(String person, String amount);

  /// No description provided for @ledgerYouOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe {person} {amount}'**
  String ledgerYouOwe(String person, String amount);

  /// No description provided for @ledgerEntryOpen.
  ///
  /// In en, this message translates to:
  /// **'This entry is still open.'**
  String get ledgerEntryOpen;

  /// No description provided for @portfolioCheck.
  ///
  /// In en, this message translates to:
  /// **'Portfolio check'**
  String get portfolioCheck;

  /// No description provided for @investedLabel.
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get investedLabel;

  /// No description provided for @currentValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get currentValueLabel;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Kuber'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks for installing. Your money, beautifully tracked.'**
  String get welcomeSubtitle;

  /// No description provided for @basicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Track every rupee'**
  String get basicsTitle;

  /// No description provided for @basicsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses, income, transfers, and budgets, all in one place.'**
  String get basicsSubtitle;

  /// No description provided for @beyondBasicsTitle.
  ///
  /// In en, this message translates to:
  /// **'There is more in here'**
  String get beyondBasicsTitle;

  /// No description provided for @beyondBasicsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lend and borrow, EMIs, investments, and handy calculators.'**
  String get beyondBasicsSubtitle;

  /// No description provided for @spaceIsYoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Your money stories'**
  String get spaceIsYoursTitle;

  /// No description provided for @spaceIsYoursSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recaps and highlights about your spending will appear right here.'**
  String get spaceIsYoursSubtitle;

  /// No description provided for @spentYesterday.
  ///
  /// In en, this message translates to:
  /// **'spent yesterday'**
  String get spentYesterday;

  /// No description provided for @topSpend.
  ///
  /// In en, this message translates to:
  /// **'Top spend: {name} on {category}'**
  String topSpend(String name, String category);

  /// No description provided for @topCategories.
  ///
  /// In en, this message translates to:
  /// **'Top categories'**
  String get topCategories;

  /// No description provided for @noSpendDay.
  ///
  /// In en, this message translates to:
  /// **'A no spend day. Nice.'**
  String get noSpendDay;

  /// No description provided for @noSpendStreak.
  ///
  /// In en, this message translates to:
  /// **'That is a {streak} day no spend streak'**
  String noSpendStreak(String streak);

  /// No description provided for @noSpendStreakEnded.
  ///
  /// In en, this message translates to:
  /// **'Your {streak} day no spend streak ended'**
  String noSpendStreakEnded(String streak);

  /// No description provided for @dailyRecapHeader.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyRecapHeader;

  /// No description provided for @weeklyRecapHeader.
  ///
  /// In en, this message translates to:
  /// **'Weekly recap'**
  String get weeklyRecapHeader;

  /// No description provided for @monthlyRecapHeader.
  ///
  /// In en, this message translates to:
  /// **'Monthly recap'**
  String get monthlyRecapHeader;

  /// No description provided for @yearlyRecapHeader.
  ///
  /// In en, this message translates to:
  /// **'Year in review'**
  String get yearlyRecapHeader;

  /// No description provided for @highlightHeader.
  ///
  /// In en, this message translates to:
  /// **'Highlight'**
  String get highlightHeader;

  /// No description provided for @loansHeader.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loansHeader;

  /// No description provided for @ledgerHeader.
  ///
  /// In en, this message translates to:
  /// **'Lend / Borrow'**
  String get ledgerHeader;

  /// No description provided for @investmentsHeader.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get investmentsHeader;

  /// No description provided for @averageMonth.
  ///
  /// In en, this message translates to:
  /// **'About {amount} a month on average'**
  String averageMonth(String amount);

  /// No description provided for @biggestMonth.
  ///
  /// In en, this message translates to:
  /// **'{month} was your biggest month at {amount}'**
  String biggestMonth(String month, String amount);

  /// No description provided for @lessLabel.
  ///
  /// In en, this message translates to:
  /// **'less'**
  String get lessLabel;

  /// No description provided for @moreLabel.
  ///
  /// In en, this message translates to:
  /// **'more'**
  String get moreLabel;

  /// No description provided for @theWeekBefore.
  ///
  /// In en, this message translates to:
  /// **'the week before'**
  String get theWeekBefore;

  /// No description provided for @aboveAverage.
  ///
  /// In en, this message translates to:
  /// **'{amount} above your 30-day average'**
  String aboveAverage(String amount);

  /// No description provided for @belowAverage.
  ///
  /// In en, this message translates to:
  /// **'{amount} below your 30-day average'**
  String belowAverage(String amount);

  /// No description provided for @toLabel.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get toLabel;

  /// No description provided for @throughPeriod.
  ///
  /// In en, this message translates to:
  /// **'Through {date}'**
  String throughPeriod(String date);

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous Week'**
  String get previousWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous Month'**
  String get previousMonth;

  /// No description provided for @thisYear.
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get thisYear;

  /// No description provided for @previousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous Year'**
  String get previousYear;

  /// No description provided for @uncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get uncategorized;

  /// No description provided for @chooseAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose app language'**
  String get chooseAppLanguage;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get selectLanguage;

  /// No description provided for @searchLanguage.
  ///
  /// In en, this message translates to:
  /// **'Search language'**
  String get searchLanguage;

  /// No description provided for @noLanguagesFound.
  ///
  /// In en, this message translates to:
  /// **'No languages found'**
  String get noLanguagesFound;

  /// No description provided for @appearanceCategory.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceCategory;

  /// No description provided for @moneyDisplayCategory.
  ///
  /// In en, this message translates to:
  /// **'Money Display'**
  String get moneyDisplayCategory;

  /// No description provided for @transactionsCategory.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionsCategory;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @setYourName.
  ///
  /// In en, this message translates to:
  /// **'Set your name'**
  String get setYourName;

  /// No description provided for @simpleLabel.
  ///
  /// In en, this message translates to:
  /// **'Simple'**
  String get simpleLabel;

  /// No description provided for @creditCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get creditCardLabel;

  /// No description provided for @bankCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank / Cash'**
  String get bankCashLabel;

  /// No description provided for @setAsDefault.
  ///
  /// In en, this message translates to:
  /// **'{name} set as default'**
  String setAsDefault(String name);

  /// No description provided for @nameSheetHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Gautam'**
  String get nameSheetHint;

  /// No description provided for @doneLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneLabel;

  /// No description provided for @moreTabSimpleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Uniform list of cards. Familiar and predictable.'**
  String get moreTabSimpleSubtitle;

  /// No description provided for @moreTabModernSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hero items, tile grid and compact lists. Differentiated by section.'**
  String get moreTabModernSubtitle;

  /// No description provided for @selectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get selectCurrency;

  /// No description provided for @searchCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, code or symbol…'**
  String get searchCurrencyHint;

  /// No description provided for @noCurrenciesFound.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get noCurrenciesFound;

  /// No description provided for @welcomeHeader.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcomeHeader;

  /// No description provided for @basicsHeader.
  ///
  /// In en, this message translates to:
  /// **'The basics'**
  String get basicsHeader;

  /// No description provided for @beyondBasicsHeader.
  ///
  /// In en, this message translates to:
  /// **'Beyond the basics'**
  String get beyondBasicsHeader;

  /// No description provided for @spaceIsYoursHeader.
  ///
  /// In en, this message translates to:
  /// **'This space is yours'**
  String get spaceIsYoursHeader;

  /// No description provided for @homeSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Let\'s manage your money wisely'**
  String get homeSubtitle1;

  /// No description provided for @homeSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Track every rupee, every day'**
  String get homeSubtitle2;

  /// No description provided for @homeSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Stay on top of your finances'**
  String get homeSubtitle3;

  /// No description provided for @homeSubtitle4.
  ///
  /// In en, this message translates to:
  /// **'Your wallet will thank you later'**
  String get homeSubtitle4;

  /// No description provided for @homeSubtitle5.
  ///
  /// In en, this message translates to:
  /// **'Small savings, big results'**
  String get homeSubtitle5;

  /// No description provided for @homeSubtitle6.
  ///
  /// In en, this message translates to:
  /// **'Every transaction counts'**
  String get homeSubtitle6;

  /// No description provided for @homeSubtitle7.
  ///
  /// In en, this message translates to:
  /// **'Building smart money habits'**
  String get homeSubtitle7;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get greetingEvening;

  /// No description provided for @errorLabel.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorLabel;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'LAST 7 DAYS'**
  String get last7Days;

  /// No description provided for @netLabel.
  ///
  /// In en, this message translates to:
  /// **'NET'**
  String get netLabel;

  /// No description provided for @spendingAnalysisEmpty.
  ///
  /// In en, this message translates to:
  /// **'No income or expense transactions in the last 7 days. Add a transaction to see your spending analysis here.\n\nNote: Transfers are not included.'**
  String get spendingAnalysisEmpty;

  /// No description provided for @notificationsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTooltip;

  /// No description provided for @askKuber.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get askKuber;

  /// No description provided for @privacyModeOn.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode: On'**
  String get privacyModeOn;

  /// No description provided for @privacyModeOff.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode: Off'**
  String get privacyModeOff;

  /// No description provided for @accountsLabel.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNTS'**
  String get accountsLabel;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'VIEW ALL'**
  String get viewAll;

  /// No description provided for @outstandingLabel.
  ///
  /// In en, this message translates to:
  /// **'OUTSTANDING'**
  String get outstandingLabel;

  /// No description provided for @availableLabel.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE'**
  String get availableLabel;

  /// No description provided for @bankLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bankLabel;

  /// No description provided for @walletLabel.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get walletLabel;

  /// No description provided for @cashLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cashLabel;

  /// No description provided for @usedLabel.
  ///
  /// In en, this message translates to:
  /// **'used'**
  String get usedLabel;

  /// No description provided for @limitLabel.
  ///
  /// In en, this message translates to:
  /// **'limit'**
  String get limitLabel;

  /// No description provided for @recurringHeader.
  ///
  /// In en, this message translates to:
  /// **'RECURRING'**
  String get recurringHeader;

  /// No description provided for @statusProcessed.
  ///
  /// In en, this message translates to:
  /// **'PROCESSED'**
  String get statusProcessed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get statusPending;

  /// No description provided for @statusScheduled.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULED'**
  String get statusScheduled;

  /// No description provided for @quickAddInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount (e.g. 200 on coffee)'**
  String get quickAddInvalidAmount;

  /// No description provided for @quickAddNoAccountNamed.
  ///
  /// In en, this message translates to:
  /// **'No account named \"{name}\" found'**
  String quickAddNoAccountNamed(String name);

  /// No description provided for @quickAddCouldNotResolveCategory.
  ///
  /// In en, this message translates to:
  /// **'Could not resolve category'**
  String get quickAddCouldNotResolveCategory;

  /// No description provided for @quickAddAdded.
  ///
  /// In en, this message translates to:
  /// **'{amount} added to {category}'**
  String quickAddAdded(String amount, String category);

  /// No description provided for @noAccountFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'No account found'**
  String get noAccountFoundTitle;

  /// No description provided for @noAccountMatchedBody.
  ///
  /// In en, this message translates to:
  /// **'No account matched \"{hint}\" and no default account is set. Set a default account in Settings to use Quick Add.'**
  String noAccountMatchedBody(String hint);

  /// No description provided for @noDefaultAccountBody.
  ///
  /// In en, this message translates to:
  /// **'No default account is set. Set one in Settings to use Quick Add.'**
  String get noDefaultAccountBody;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @quickAddTitle.
  ///
  /// In en, this message translates to:
  /// **'QUICK ADD (BETA)'**
  String get quickAddTitle;

  /// No description provided for @quickAddInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get quickAddInfoTitle;

  /// No description provided for @quickAddInfoDesc.
  ///
  /// In en, this message translates to:
  /// **'Record an expense instantly using natural language. No forms, no tapping. Just type what you spent and Kuber figures out the rest.'**
  String get quickAddInfoDesc;

  /// No description provided for @quickAddBasicAmount.
  ///
  /// In en, this message translates to:
  /// **'Basic Amount'**
  String get quickAddBasicAmount;

  /// No description provided for @quickAddBasicAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'\"250\" or \"₹250\" adds ₹250 to the General category.'**
  String get quickAddBasicAmountDesc;

  /// No description provided for @quickAddWithCategory.
  ///
  /// In en, this message translates to:
  /// **'With Category'**
  String get quickAddWithCategory;

  /// No description provided for @quickAddWithCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'\"250 on food\", \"150 in gaming\", \"300 for rent\" links to an existing category or creates one.'**
  String get quickAddWithCategoryDesc;

  /// No description provided for @quickAddWithAccount.
  ///
  /// In en, this message translates to:
  /// **'With Account'**
  String get quickAddWithAccount;

  /// No description provided for @quickAddWithAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'\"150 for uber from hdfc\" matches your HDFC account by name.'**
  String get quickAddWithAccountDesc;

  /// No description provided for @quickAddActionWords.
  ///
  /// In en, this message translates to:
  /// **'Action Words'**
  String get quickAddActionWords;

  /// No description provided for @quickAddActionWordsDesc.
  ///
  /// In en, this message translates to:
  /// **'\"Add 200 on coffee\", \"Log 500 for groceries\", \"Create 1000 in savings\" - leading action words are stripped automatically.'**
  String get quickAddActionWordsDesc;

  /// No description provided for @quickAddDefaultAccountInfo.
  ///
  /// In en, this message translates to:
  /// **'Default Account'**
  String get quickAddDefaultAccountInfo;

  /// No description provided for @quickAddDefaultAccountInfoDesc.
  ///
  /// In en, this message translates to:
  /// **'Set a default account in Settings to skip typing \"from ...\" every time.'**
  String get quickAddDefaultAccountInfoDesc;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 250 on groceries from HDFC'**
  String get quickAddHint;

  /// No description provided for @spendingPattern.
  ///
  /// In en, this message translates to:
  /// **'SPENDING PATTERN'**
  String get spendingPattern;

  /// No description provided for @avgDaily.
  ///
  /// In en, this message translates to:
  /// **'AVG DAILY'**
  String get avgDaily;

  /// No description provided for @last90Days.
  ///
  /// In en, this message translates to:
  /// **'last 90 days'**
  String get last90Days;

  /// No description provided for @statThisMonth.
  ///
  /// In en, this message translates to:
  /// **'THIS MONTH'**
  String get statThisMonth;

  /// No description provided for @statDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String statDays(String days);

  /// No description provided for @projectedLabel.
  ///
  /// In en, this message translates to:
  /// **'PROJECTED'**
  String get projectedLabel;

  /// No description provided for @endOfMonth.
  ///
  /// In en, this message translates to:
  /// **'end of month'**
  String get endOfMonth;

  /// No description provided for @budgetSnapshot.
  ///
  /// In en, this message translates to:
  /// **'BUDGET SNAPSHOT'**
  String get budgetSnapshot;

  /// No description provided for @budgetExceeded.
  ///
  /// In en, this message translates to:
  /// **'Exceeded'**
  String get budgetExceeded;

  /// No description provided for @budgetHighUsage.
  ///
  /// In en, this message translates to:
  /// **'High usage'**
  String get budgetHighUsage;

  /// No description provided for @budgetNearLimit.
  ///
  /// In en, this message translates to:
  /// **'Near limit'**
  String get budgetNearLimit;

  /// No description provided for @budgetOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get budgetOnTrack;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @budgetRemaining.
  ///
  /// In en, this message translates to:
  /// **'{amount} remaining'**
  String budgetRemaining(String amount);

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'RECENT TRANSACTIONS'**
  String get recentTransactions;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get noTransactionsYet;

  /// No description provided for @smartInsights.
  ///
  /// In en, this message translates to:
  /// **'SMART INSIGHTS'**
  String get smartInsights;

  /// No description provided for @smartInsightsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Keep adding transactions to unlock\ninsights about your finances.'**
  String get smartInsightsEmpty;

  /// No description provided for @insightLabelWeekdayPattern.
  ///
  /// In en, this message translates to:
  /// **'WEEKDAY PATTERN'**
  String get insightLabelWeekdayPattern;

  /// No description provided for @insightLabelTopCategory.
  ///
  /// In en, this message translates to:
  /// **'TOP CATEGORY'**
  String get insightLabelTopCategory;

  /// No description provided for @insightLabelCategoryTrend.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY TREND'**
  String get insightLabelCategoryTrend;

  /// No description provided for @insightLabelMonthTrend.
  ///
  /// In en, this message translates to:
  /// **'MONTH TREND'**
  String get insightLabelMonthTrend;

  /// No description provided for @insightLabelWeekendPattern.
  ///
  /// In en, this message translates to:
  /// **'WEEKEND PATTERN'**
  String get insightLabelWeekendPattern;

  /// No description provided for @insightLabelBigExpense.
  ///
  /// In en, this message translates to:
  /// **'BIG EXPENSE'**
  String get insightLabelBigExpense;

  /// No description provided for @insightLabelSavings.
  ///
  /// In en, this message translates to:
  /// **'SAVINGS'**
  String get insightLabelSavings;

  /// No description provided for @insightLabelRecurring.
  ///
  /// In en, this message translates to:
  /// **'RECURRING'**
  String get insightLabelRecurring;

  /// No description provided for @insightLabelStreak.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get insightLabelStreak;

  /// No description provided for @insightLabelToday.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get insightLabelToday;

  /// No description provided for @insightLabelThisWeek.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK'**
  String get insightLabelThisWeek;

  /// No description provided for @insightLabelDidYouKnow.
  ///
  /// In en, this message translates to:
  /// **'DID YOU KNOW'**
  String get insightLabelDidYouKnow;

  /// No description provided for @insightLabelLoans.
  ///
  /// In en, this message translates to:
  /// **'LOANS'**
  String get insightLabelLoans;

  /// No description provided for @insightLabelLoanInterest.
  ///
  /// In en, this message translates to:
  /// **'LOAN INTEREST'**
  String get insightLabelLoanInterest;

  /// No description provided for @insightLabelLendBorrow.
  ///
  /// In en, this message translates to:
  /// **'LEND / BORROW'**
  String get insightLabelLendBorrow;

  /// No description provided for @insightLabelInvestments.
  ///
  /// In en, this message translates to:
  /// **'INVESTMENTS'**
  String get insightLabelInvestments;

  /// No description provided for @insightLabelTopInvestment.
  ///
  /// In en, this message translates to:
  /// **'TOP INVESTMENT'**
  String get insightLabelTopInvestment;

  /// No description provided for @insightLabelSummary.
  ///
  /// In en, this message translates to:
  /// **'SUMMARY'**
  String get insightLabelSummary;

  /// No description provided for @insightLabelTip.
  ///
  /// In en, this message translates to:
  /// **'TIP'**
  String get insightLabelTip;

  /// No description provided for @weekdayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get weekdaySunday;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction\nHistory'**
  String get historyTitle;

  /// No description provided for @historyDescription.
  ///
  /// In en, this message translates to:
  /// **'Your past expenses, incomes and transfers'**
  String get historyDescription;

  /// No description provided for @exportLabel.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get exportLabel;

  /// No description provided for @expLabel.
  ///
  /// In en, this message translates to:
  /// **'EXP'**
  String get expLabel;

  /// No description provided for @incLabel.
  ///
  /// In en, this message translates to:
  /// **'INC'**
  String get incLabel;

  /// No description provided for @showingLabel.
  ///
  /// In en, this message translates to:
  /// **'SHOWING'**
  String get showingLabel;

  /// No description provided for @transactionsLabel.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTIONS'**
  String get transactionsLabel;

  /// No description provided for @noTransactionsFound.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactionsFound;

  /// No description provided for @startTrackingExpenses.
  ///
  /// In en, this message translates to:
  /// **'Start tracking your expenses'**
  String get startTrackingExpenses;

  /// No description provided for @adjustSearchFilters.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filters'**
  String get adjustSearchFilters;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get addTransaction;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(String count);

  /// No description provided for @deleteTransactionsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} transactions?'**
  String deleteTransactionsConfirm(String count);

  /// No description provided for @actionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get actionCannotBeUndone;

  /// No description provided for @transactionsDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions deleted'**
  String transactionsDeleted(String count);

  /// No description provided for @tagsMoreCount.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String tagsMoreCount(String count);

  /// No description provided for @accountCorrectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Account correction · excluded from analytics'**
  String get accountCorrectionSubtitle;

  /// No description provided for @unknownLabel.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknownLabel;

  /// No description provided for @transferLabel.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferLabel;

  /// No description provided for @adjustmentLabel.
  ///
  /// In en, this message translates to:
  /// **'ADJUSTMENT'**
  String get adjustmentLabel;

  /// No description provided for @editTransfer.
  ///
  /// In en, this message translates to:
  /// **'Edit Transfer'**
  String get editTransfer;

  /// No description provided for @editTransaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get editTransaction;

  /// No description provided for @saveAndAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Save & Add Another'**
  String get saveAndAddAnother;

  /// No description provided for @fromAccount.
  ///
  /// In en, this message translates to:
  /// **'FROM ACCOUNT'**
  String get fromAccount;

  /// No description provided for @toAccount.
  ///
  /// In en, this message translates to:
  /// **'TO ACCOUNT'**
  String get toAccount;

  /// No description provided for @transactionNameHint.
  ///
  /// In en, this message translates to:
  /// **'Transaction name'**
  String get transactionNameHint;

  /// No description provided for @categoryUpper.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get categoryUpper;

  /// No description provided for @selectLabel.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectLabel;

  /// No description provided for @updateExpense.
  ///
  /// In en, this message translates to:
  /// **'Update Expense'**
  String get updateExpense;

  /// No description provided for @updateIncome.
  ///
  /// In en, this message translates to:
  /// **'Update Income'**
  String get updateIncome;

  /// No description provided for @updateTransferBtn.
  ///
  /// In en, this message translates to:
  /// **'Update Transfer'**
  String get updateTransferBtn;

  /// No description provided for @saveExpense.
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get saveExpense;

  /// No description provided for @saveIncome.
  ///
  /// In en, this message translates to:
  /// **'Save Income'**
  String get saveIncome;

  /// No description provided for @saveTransferBtn.
  ///
  /// In en, this message translates to:
  /// **'Save Transfer'**
  String get saveTransferBtn;

  /// No description provided for @enterTransactionName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a transaction name'**
  String get enterTransactionName;

  /// No description provided for @enterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get enterValidAmount;

  /// No description provided for @selectCategoryError.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get selectCategoryError;

  /// No description provided for @selectAccountError.
  ///
  /// In en, this message translates to:
  /// **'Please select an account'**
  String get selectAccountError;

  /// No description provided for @selectSourceAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select a source account'**
  String get selectSourceAccount;

  /// No description provided for @selectDestinationAccount.
  ///
  /// In en, this message translates to:
  /// **'Please select a destination account'**
  String get selectDestinationAccount;

  /// No description provided for @accountsMustDiffer.
  ///
  /// In en, this message translates to:
  /// **'Source and destination accounts must be different'**
  String get accountsMustDiffer;

  /// No description provided for @failedToSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String failedToSave(String error);

  /// No description provided for @addAnotherPrompt.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved! Add another?'**
  String get addAnotherPrompt;

  /// No description provided for @transactionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated'**
  String get transactionUpdated;

  /// No description provided for @transactionSaved.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved'**
  String get transactionSaved;

  /// No description provided for @transferUpdated.
  ///
  /// In en, this message translates to:
  /// **'Transfer updated'**
  String get transferUpdated;

  /// No description provided for @transferSaved.
  ///
  /// In en, this message translates to:
  /// **'Transfer saved'**
  String get transferSaved;

  /// No description provided for @creditCardPayment.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Payment'**
  String get creditCardPayment;

  /// No description provided for @creditCardWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Withdrawal'**
  String get creditCardWithdrawal;

  /// No description provided for @creditCardTransfer.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Transfer'**
  String get creditCardTransfer;

  /// No description provided for @selectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategoryTitle;

  /// No description provided for @searchCategories.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get searchCategories;

  /// No description provided for @noCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No categories found'**
  String get noCategoriesFound;

  /// No description provided for @ungrouped.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get ungrouped;

  /// No description provided for @addNewCategory.
  ///
  /// In en, this message translates to:
  /// **'Add new category'**
  String get addNewCategory;

  /// No description provided for @budgetExists.
  ///
  /// In en, this message translates to:
  /// **'BUDGET EXISTS'**
  String get budgetExists;

  /// No description provided for @selectAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Account'**
  String get selectAccountTitle;

  /// No description provided for @chooseAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the account for this transaction'**
  String get chooseAccountSubtitle;

  /// No description provided for @noAccountsYet.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get noAccountsYet;

  /// No description provided for @addNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Add new account'**
  String get addNewAccount;

  /// No description provided for @addNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get addNoteHint;

  /// No description provided for @tagsUpper.
  ///
  /// In en, this message translates to:
  /// **'TAGS'**
  String get tagsUpper;

  /// No description provided for @noTagsSelected.
  ///
  /// In en, this message translates to:
  /// **'No tags selected'**
  String get noTagsSelected;

  /// No description provided for @tagsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tags selected'**
  String tagsSelectedCount(String count);

  /// No description provided for @dateTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'DATE & TIME'**
  String get dateTimeLabel;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @yesterdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterdayLabel;

  /// No description provided for @expenseLabel.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expenseLabel;

  /// No description provided for @incomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeLabel;

  /// No description provided for @budgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budgetLabel;

  /// No description provided for @attachmentsLabel.
  ///
  /// In en, this message translates to:
  /// **'ATTACHMENTS'**
  String get attachmentsLabel;

  /// No description provided for @addImageOrPdf.
  ///
  /// In en, this message translates to:
  /// **'Add image or PDF'**
  String get addImageOrPdf;

  /// No description provided for @filesAttached.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file attached} other{{count} files attached}}'**
  String filesAttached(int count);

  /// No description provided for @addAttachments.
  ///
  /// In en, this message translates to:
  /// **'Add Attachments'**
  String get addAttachments;

  /// No description provided for @max5mb.
  ///
  /// In en, this message translates to:
  /// **'Max 5MB per file'**
  String get max5mb;

  /// No description provided for @cameraLabel.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraLabel;

  /// No description provided for @galleryLabel.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get galleryLabel;

  /// No description provided for @fileExceeds5mb.
  ///
  /// In en, this message translates to:
  /// **'File exceeds 5MB limit'**
  String get fileExceeds5mb;

  /// No description provided for @failedToPickImage.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick image: {error}'**
  String failedToPickImage(String error);

  /// No description provided for @transactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionDeleted;

  /// No description provided for @transferDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transfer deleted'**
  String get transferDeleted;

  /// No description provided for @undoLabel.
  ///
  /// In en, this message translates to:
  /// **'UNDO'**
  String get undoLabel;

  /// No description provided for @transactionAmount.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTION AMOUNT'**
  String get transactionAmount;

  /// No description provided for @accountUpper.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get accountUpper;

  /// No description provided for @notesUpper.
  ///
  /// In en, this message translates to:
  /// **'NOTES'**
  String get notesUpper;

  /// No description provided for @addedUsingPrompt.
  ///
  /// In en, this message translates to:
  /// **'ADDED USING PROMPT'**
  String get addedUsingPrompt;

  /// No description provided for @attachedTags.
  ///
  /// In en, this message translates to:
  /// **'ATTACHED TAGS'**
  String get attachedTags;

  /// No description provided for @noneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// No description provided for @filtersUpper.
  ///
  /// In en, this message translates to:
  /// **'FILTERS'**
  String get filtersUpper;

  /// No description provided for @filterExpensesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter expenses'**
  String get filterExpensesTooltip;

  /// No description provided for @filterExp.
  ///
  /// In en, this message translates to:
  /// **'Exp'**
  String get filterExp;

  /// No description provided for @filterIncomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter income'**
  String get filterIncomeTooltip;

  /// No description provided for @filterInc.
  ///
  /// In en, this message translates to:
  /// **'Inc'**
  String get filterInc;

  /// No description provided for @advancedFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get advancedFiltersTooltip;

  /// No description provided for @clearFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFiltersTooltip;

  /// No description provided for @searchTransactionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search transactions'**
  String get searchTransactionsTooltip;

  /// No description provided for @searchTransactionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search transactions...'**
  String get searchTransactionsHint;

  /// No description provided for @applySearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Apply search'**
  String get applySearchTooltip;

  /// No description provided for @selectRange.
  ///
  /// In en, this message translates to:
  /// **'Select Range'**
  String get selectRange;

  /// No description provided for @advancedFiltersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get advancedFiltersTitle;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'CLEAR ALL'**
  String get clearAll;

  /// No description provided for @dateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'DATE RANGE'**
  String get dateRangeLabel;

  /// No description provided for @selectDateRange.
  ///
  /// In en, this message translates to:
  /// **'Select date range'**
  String get selectDateRange;

  /// No description provided for @transactionNameLabel.
  ///
  /// In en, this message translates to:
  /// **'TRANSACTION NAME'**
  String get transactionNameLabel;

  /// No description provided for @searchViaName.
  ///
  /// In en, this message translates to:
  /// **'Search via name.'**
  String get searchViaName;

  /// No description provided for @typeFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get typeFilterLabel;

  /// No description provided for @amountRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT RANGE'**
  String get amountRangeLabel;

  /// No description provided for @minLabel.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minLabel;

  /// No description provided for @maxLabel.
  ///
  /// In en, this message translates to:
  /// **'max'**
  String get maxLabel;

  /// No description provided for @errorLoadingAccounts.
  ///
  /// In en, this message translates to:
  /// **'Error loading accounts'**
  String get errorLoadingAccounts;

  /// No description provided for @categoriesLabel.
  ///
  /// In en, this message translates to:
  /// **'CATEGORIES'**
  String get categoriesLabel;

  /// No description provided for @errorLoadingCategories.
  ///
  /// In en, this message translates to:
  /// **'Error loading categories'**
  String get errorLoadingCategories;

  /// No description provided for @errorLoadingTags.
  ///
  /// In en, this message translates to:
  /// **'Error loading tags'**
  String get errorLoadingTags;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'APPLY FILTERS'**
  String get applyFilters;

  /// No description provided for @creditShort.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get creditShort;

  /// No description provided for @bucketDawn.
  ///
  /// In en, this message translates to:
  /// **'Dawn'**
  String get bucketDawn;

  /// No description provided for @bucketMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get bucketMorning;

  /// No description provided for @bucketNoon.
  ///
  /// In en, this message translates to:
  /// **'Noon'**
  String get bucketNoon;

  /// No description provided for @bucketEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get bucketEvening;

  /// No description provided for @bucketNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get bucketNight;

  /// No description provided for @weekLabel.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekLabel;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Spending\nAnalytics'**
  String get analyticsTitle;

  /// No description provided for @analyticsDescription.
  ///
  /// In en, this message translates to:
  /// **'Visualize your spending patterns'**
  String get analyticsDescription;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @noTransactionsForPeriod.
  ///
  /// In en, this message translates to:
  /// **'No transactions found for this period'**
  String get noTransactionsForPeriod;

  /// No description provided for @biggestTransactions.
  ///
  /// In en, this message translates to:
  /// **'Biggest Transactions'**
  String get biggestTransactions;

  /// No description provided for @spendingTrend.
  ///
  /// In en, this message translates to:
  /// **'Spending Trend'**
  String get spendingTrend;

  /// No description provided for @activeSelection.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE SELECTION'**
  String get activeSelection;

  /// No description provided for @quickFilters.
  ///
  /// In en, this message translates to:
  /// **'QUICK FILTERS'**
  String get quickFilters;

  /// No description provided for @jumpTo.
  ///
  /// In en, this message translates to:
  /// **'Jump To'**
  String get jumpTo;

  /// No description provided for @invalidFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid format'**
  String get invalidFormat;

  /// No description provided for @startBeforeEnd.
  ///
  /// In en, this message translates to:
  /// **'Start must be before End'**
  String get startBeforeEnd;

  /// No description provided for @futureDatesNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Future dates not allowed'**
  String get futureDatesNotAllowed;

  /// No description provided for @manualDateRange.
  ///
  /// In en, this message translates to:
  /// **'Manual Date Range'**
  String get manualDateRange;

  /// No description provided for @manualDateRangeDesc.
  ///
  /// In en, this message translates to:
  /// **'Specify a custom period for your financial analysis.'**
  String get manualDateRangeDesc;

  /// No description provided for @fromDateLabel.
  ///
  /// In en, this message translates to:
  /// **'FROM DATE (DD/MM/YYYY)'**
  String get fromDateLabel;

  /// No description provided for @toDateLabel.
  ///
  /// In en, this message translates to:
  /// **'TO DATE (DD/MM/YYYY)'**
  String get toDateLabel;

  /// No description provided for @doneUpper.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get doneUpper;

  /// No description provided for @cancelUpper.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancelUpper;

  /// No description provided for @thresholdSettings.
  ///
  /// In en, this message translates to:
  /// **'Threshold Settings'**
  String get thresholdSettings;

  /// No description provided for @resetToDefaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to Defaults'**
  String get resetToDefaults;

  /// No description provided for @thresholdSmallDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount below which transactions are marked as Small.'**
  String get thresholdSmallDesc;

  /// No description provided for @thresholdLargeDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount above which transactions are marked as Large.'**
  String get thresholdLargeDesc;

  /// No description provided for @previewLogic.
  ///
  /// In en, this message translates to:
  /// **'PREVIEW LOGIC'**
  String get previewLogic;

  /// No description provided for @sizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmall;

  /// No description provided for @sizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMedium;

  /// No description provided for @sizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLarge;

  /// No description provided for @budgetVsActual.
  ///
  /// In en, this message translates to:
  /// **'Budget vs Actual'**
  String get budgetVsActual;

  /// No description provided for @errorLoadingBudgets.
  ///
  /// In en, this message translates to:
  /// **'Error loading budgets'**
  String get errorLoadingBudgets;

  /// No description provided for @noActiveBudgets.
  ///
  /// In en, this message translates to:
  /// **'No active budgets'**
  String get noActiveBudgets;

  /// No description provided for @tagWiseAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Tag-wise Analytics'**
  String get tagWiseAnalytics;

  /// No description provided for @spendingByTag.
  ///
  /// In en, this message translates to:
  /// **'Spending by Tag'**
  String get spendingByTag;

  /// No description provided for @topTagsContribution.
  ///
  /// In en, this message translates to:
  /// **'TOP TAGS CONTRIBUTION'**
  String get topTagsContribution;

  /// No description provided for @noTagsInRange.
  ///
  /// In en, this message translates to:
  /// **'There are no tag-related transactions in your selected date range'**
  String get noTagsInRange;

  /// No description provided for @spendingDistribution.
  ///
  /// In en, this message translates to:
  /// **'Spending Distribution'**
  String get spendingDistribution;

  /// No description provided for @groupLabel.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get groupLabel;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @transactionSizeDistribution.
  ///
  /// In en, this message translates to:
  /// **'Transaction Size Distribution'**
  String get transactionSizeDistribution;

  /// No description provided for @frequencyByTicketSize.
  ///
  /// In en, this message translates to:
  /// **'Frequency by ticket size'**
  String get frequencyByTicketSize;

  /// No description provided for @avgWeeklyHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Avg Weekly Heatmap'**
  String get avgWeeklyHeatmap;

  /// No description provided for @basedOnSelectedFilter.
  ///
  /// In en, this message translates to:
  /// **'Based on your selected filter'**
  String get basedOnSelectedFilter;

  /// No description provided for @intensity.
  ///
  /// In en, this message translates to:
  /// **'INTENSITY'**
  String get intensity;

  /// No description provided for @applyFilter.
  ///
  /// In en, this message translates to:
  /// **'Apply Filter'**
  String get applyFilter;

  /// No description provided for @thresholdFloorHeading.
  ///
  /// In en, this message translates to:
  /// **'Small/Medium Boundary (Floor)'**
  String get thresholdFloorHeading;

  /// No description provided for @thresholdCeilingHeading.
  ///
  /// In en, this message translates to:
  /// **'Medium/Large Boundary (Ceiling)'**
  String get thresholdCeilingHeading;

  /// No description provided for @manageAccounts.
  ///
  /// In en, this message translates to:
  /// **'Manage\nAccounts'**
  String get manageAccounts;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get addAccount;

  /// No description provided for @editAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get editAccount;

  /// No description provided for @addFirstAccount.
  ///
  /// In en, this message translates to:
  /// **'Add your first account to start tracking'**
  String get addFirstAccount;

  /// No description provided for @addAnotherAccount.
  ///
  /// In en, this message translates to:
  /// **'Add another account'**
  String get addAnotherAccount;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCE'**
  String get availableBalance;

  /// No description provided for @limitUpper.
  ///
  /// In en, this message translates to:
  /// **'LIMIT'**
  String get limitUpper;

  /// No description provided for @defaultUpper.
  ///
  /// In en, this message translates to:
  /// **'DEFAULT'**
  String get defaultUpper;

  /// No description provided for @addTransactionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get addTransactionTooltip;

  /// No description provided for @savingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Savings Account'**
  String get savingsAccount;

  /// No description provided for @viewTransactions.
  ///
  /// In en, this message translates to:
  /// **'View Transactions'**
  String get viewTransactions;

  /// No description provided for @errorLoadingBalance.
  ///
  /// In en, this message translates to:
  /// **'Error loading balance'**
  String get errorLoadingBalance;

  /// No description provided for @editLimitSpent.
  ///
  /// In en, this message translates to:
  /// **'Edit limit spent'**
  String get editLimitSpent;

  /// No description provided for @editBalance.
  ///
  /// In en, this message translates to:
  /// **'Edit balance'**
  String get editBalance;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @removeDefault.
  ///
  /// In en, this message translates to:
  /// **'Remove Default'**
  String get removeDefault;

  /// No description provided for @setAsDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Set as Default'**
  String get setAsDefaultLabel;

  /// No description provided for @currentAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'CURRENT AVAILABLE BALANCE'**
  String get currentAvailableBalance;

  /// No description provided for @limitSpent.
  ///
  /// In en, this message translates to:
  /// **'LIMIT SPENT'**
  String get limitSpent;

  /// No description provided for @totalLimit.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LIMIT'**
  String get totalLimit;

  /// No description provided for @cannotDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete account'**
  String get cannotDeleteAccount;

  /// No description provided for @cannotDeleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This account has transactions linked to it. To delete this account, delete the linked transactions first.'**
  String get cannotDeleteAccountBody;

  /// No description provided for @okLabel.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okLabel;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get deleteAccountConfirm;

  /// No description provided for @limitSpentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Limit spent updated successfully'**
  String get limitSpentUpdated;

  /// No description provided for @balanceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Balance updated successfully'**
  String get balanceUpdated;

  /// No description provided for @currentLimitSpent.
  ///
  /// In en, this message translates to:
  /// **'CURRENT LIMIT SPENT'**
  String get currentLimitSpent;

  /// No description provided for @currentBalance.
  ///
  /// In en, this message translates to:
  /// **'CURRENT BALANCE'**
  String get currentBalance;

  /// No description provided for @newLimitSpent.
  ///
  /// In en, this message translates to:
  /// **'New Limit Spent'**
  String get newLimitSpent;

  /// No description provided for @newBalance.
  ///
  /// In en, this message translates to:
  /// **'New Balance'**
  String get newBalance;

  /// No description provided for @enterAccountName.
  ///
  /// In en, this message translates to:
  /// **'Please enter an account name'**
  String get enterAccountName;

  /// No description provided for @identity.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get identity;

  /// No description provided for @creditCardName.
  ///
  /// In en, this message translates to:
  /// **'Credit card name'**
  String get creditCardName;

  /// No description provided for @cashName.
  ///
  /// In en, this message translates to:
  /// **'Cash name'**
  String get cashName;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get bankName;

  /// No description provided for @iconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get iconLabel;

  /// No description provided for @colorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get colorLabel;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @last4DigitsHint.
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits (optional)'**
  String get last4DigitsHint;

  /// No description provided for @balanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balanceLabel;

  /// No description provided for @initialBalance.
  ///
  /// In en, this message translates to:
  /// **'Initial balance'**
  String get initialBalance;

  /// No description provided for @limitSpentField.
  ///
  /// In en, this message translates to:
  /// **'Limit spent'**
  String get limitSpentField;

  /// No description provided for @totalLimitField.
  ///
  /// In en, this message translates to:
  /// **'Total limit'**
  String get totalLimitField;

  /// No description provided for @saveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get saveAccount;

  /// No description provided for @totalNetWorth.
  ///
  /// In en, this message translates to:
  /// **'TOTAL NET WORTH'**
  String get totalNetWorth;

  /// No description provided for @assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get assets;

  /// No description provided for @debt.
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get debt;

  /// No description provided for @cardLast4Note.
  ///
  /// In en, this message translates to:
  /// **'Card\'s last 4 digits · not shared anywhere'**
  String get cardLast4Note;

  /// No description provided for @lastTransaction.
  ///
  /// In en, this message translates to:
  /// **'Last transaction {time}'**
  String lastTransaction(String time);

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}? This action cannot be undone.'**
  String deleteAccountBody(String name);

  /// No description provided for @adjustmentNote.
  ///
  /// In en, this message translates to:
  /// **'adjustment will be recorded as a transaction (analytics won\'t be affected)'**
  String get adjustmentNote;

  /// No description provided for @trackBudgets.
  ///
  /// In en, this message translates to:
  /// **'Track\nBudgets'**
  String get trackBudgets;

  /// No description provided for @createBudget.
  ///
  /// In en, this message translates to:
  /// **'Create Budget'**
  String get createBudget;

  /// No description provided for @editBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get editBudget;

  /// No description provided for @noBudgetsYet.
  ///
  /// In en, this message translates to:
  /// **'No budgets yet'**
  String get noBudgetsYet;

  /// No description provided for @createBudgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Create budgets to control your spending per category'**
  String get createBudgetsDesc;

  /// No description provided for @disabledUpper.
  ///
  /// In en, this message translates to:
  /// **'DISABLED'**
  String get disabledUpper;

  /// No description provided for @expiredUpper.
  ///
  /// In en, this message translates to:
  /// **'EXPIRED'**
  String get expiredUpper;

  /// No description provided for @budgetPeriodEnded.
  ///
  /// In en, this message translates to:
  /// **'BUDGET PERIOD ENDED'**
  String get budgetPeriodEnded;

  /// No description provided for @budgetPaused.
  ///
  /// In en, this message translates to:
  /// **'BUDGET IS CURRENTLY PAUSED'**
  String get budgetPaused;

  /// No description provided for @budgetResetsIn.
  ///
  /// In en, this message translates to:
  /// **'RESETS IN {count, plural, =1{1 DAY} other{{count} DAYS}}'**
  String budgetResetsIn(int count);

  /// No description provided for @budgetExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'EXPIRES IN {count, plural, =1{1 DAY} other{{count} DAYS}}'**
  String budgetExpiresIn(int count);

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressLabel;

  /// No description provided for @selectCategoryUpper.
  ///
  /// In en, this message translates to:
  /// **'SELECT CATEGORY'**
  String get selectCategoryUpper;

  /// No description provided for @budgetAmount.
  ///
  /// In en, this message translates to:
  /// **'BUDGET AMOUNT'**
  String get budgetAmount;

  /// No description provided for @appliesTo.
  ///
  /// In en, this message translates to:
  /// **'APPLIES TO'**
  String get appliesTo;

  /// No description provided for @thisMonthOnly.
  ///
  /// In en, this message translates to:
  /// **'This month\nonly'**
  String get thisMonthOnly;

  /// No description provided for @everyMonth.
  ///
  /// In en, this message translates to:
  /// **'Every\nmonth'**
  String get everyMonth;

  /// No description provided for @budgetAlerts.
  ///
  /// In en, this message translates to:
  /// **'BUDGET ALERTS'**
  String get budgetAlerts;

  /// No description provided for @addAlert.
  ///
  /// In en, this message translates to:
  /// **'ADD ALERT'**
  String get addAlert;

  /// No description provided for @saveBudget.
  ///
  /// In en, this message translates to:
  /// **'SAVE BUDGET'**
  String get saveBudget;

  /// No description provided for @tapToChangeCategory.
  ///
  /// In en, this message translates to:
  /// **'Tap to change category'**
  String get tapToChangeCategory;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get chooseCategory;

  /// No description provided for @monthlyBudgetPlan.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY BUDGET PLAN'**
  String get monthlyBudgetPlan;

  /// No description provided for @currentSpending.
  ///
  /// In en, this message translates to:
  /// **'CURRENT SPENDING'**
  String get currentSpending;

  /// No description provided for @utilization.
  ///
  /// In en, this message translates to:
  /// **'UTILIZATION'**
  String get utilization;

  /// No description provided for @budgetDetails.
  ///
  /// In en, this message translates to:
  /// **'BUDGET DETAILS'**
  String get budgetDetails;

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'CREATED ON'**
  String get createdOn;

  /// No description provided for @renewsOn.
  ///
  /// In en, this message translates to:
  /// **'RENEWS ON'**
  String get renewsOn;

  /// No description provided for @expiresOn.
  ///
  /// In en, this message translates to:
  /// **'EXPIRES ON'**
  String get expiresOn;

  /// No description provided for @startedOn.
  ///
  /// In en, this message translates to:
  /// **'STARTED ON'**
  String get startedOn;

  /// No description provided for @statusUpper.
  ///
  /// In en, this message translates to:
  /// **'STATUS'**
  String get statusUpper;

  /// No description provided for @activeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeLabel;

  /// No description provided for @pausedLabel.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get pausedLabel;

  /// No description provided for @activeAlerts.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE ALERTS'**
  String get activeAlerts;

  /// No description provided for @noAlertsSet.
  ///
  /// In en, this message translates to:
  /// **'No alerts set'**
  String get noAlertsSet;

  /// No description provided for @actionsUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIONS'**
  String get actionsUpper;

  /// No description provided for @pauseLabel.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseLabel;

  /// No description provided for @resumeLabel.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeLabel;

  /// No description provided for @historyLabel.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyLabel;

  /// No description provided for @deleteBudgetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete budget?'**
  String get deleteBudgetConfirm;

  /// No description provided for @budgetHistory.
  ///
  /// In en, this message translates to:
  /// **'Budget History'**
  String get budgetHistory;

  /// No description provided for @noHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No History Yet'**
  String get noHistoryYet;

  /// No description provided for @budgetHistoryEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Your spending history for this budget will appear here once transactions are recorded.'**
  String get budgetHistoryEmptyDesc;

  /// No description provided for @overBudget.
  ///
  /// In en, this message translates to:
  /// **'OVER BUDGET'**
  String get overBudget;

  /// No description provided for @underBudget.
  ///
  /// In en, this message translates to:
  /// **'UNDER BUDGET'**
  String get underBudget;

  /// No description provided for @enterValidValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value'**
  String get enterValidValue;

  /// No description provided for @amountExceedsBudget.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot exceed budget limit'**
  String get amountExceedsBudget;

  /// No description provided for @alertAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'An alert for this value already exists'**
  String get alertAlreadyExists;

  /// No description provided for @addAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Alert'**
  String get addAlertTitle;

  /// No description provided for @selectAlertType.
  ///
  /// In en, this message translates to:
  /// **'SELECT ALERT TYPE'**
  String get selectAlertType;

  /// No description provided for @percentageType.
  ///
  /// In en, this message translates to:
  /// **'Percentage (%)'**
  String get percentageType;

  /// No description provided for @pushNotification.
  ///
  /// In en, this message translates to:
  /// **'Push Notification'**
  String get pushNotification;

  /// No description provided for @exceededBy.
  ///
  /// In en, this message translates to:
  /// **'EXCEEDED BY {amount}'**
  String exceededBy(String amount);

  /// No description provided for @budgetAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'A budget already exists for this category'**
  String get budgetAlreadyExists;

  /// No description provided for @deleteBudgetBody.
  ///
  /// In en, this message translates to:
  /// **'The budget for \"{name}\" will be permanently deleted.'**
  String deleteBudgetBody(String name);

  /// No description provided for @alertDesc.
  ///
  /// In en, this message translates to:
  /// **'Alert me when spending reaches {value} of my monthly budget.'**
  String alertDesc(String value);

  /// No description provided for @percentageCannotExceed.
  ///
  /// In en, this message translates to:
  /// **'Percentage cannot exceed 100%'**
  String get percentageCannotExceed;

  /// No description provided for @alertAmountType.
  ///
  /// In en, this message translates to:
  /// **'Fixed Amount ({symbol})'**
  String alertAmountType(String symbol);

  /// No description provided for @loansTitle.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loansTitle;

  /// No description provided for @addLoan.
  ///
  /// In en, this message translates to:
  /// **'Add Loan'**
  String get addLoan;

  /// No description provided for @noLoansAdded.
  ///
  /// In en, this message translates to:
  /// **'No loans added'**
  String get noLoansAdded;

  /// No description provided for @loansEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap + to track your first loan EMI'**
  String get loansEmptyDesc;

  /// No description provided for @activeLoans.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE LOANS'**
  String get activeLoans;

  /// No description provided for @editLoan.
  ///
  /// In en, this message translates to:
  /// **'Edit loan'**
  String get editLoan;

  /// No description provided for @newLoan.
  ///
  /// In en, this message translates to:
  /// **'New loan'**
  String get newLoan;

  /// No description provided for @loanAmount.
  ///
  /// In en, this message translates to:
  /// **'Loan amount'**
  String get loanAmount;

  /// No description provided for @totalPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Total principal'**
  String get totalPrincipal;

  /// No description provided for @loanType.
  ///
  /// In en, this message translates to:
  /// **'Loan type'**
  String get loanType;

  /// No description provided for @loanTypeVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get loanTypeVehicle;

  /// No description provided for @loanTypePersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get loanTypePersonal;

  /// No description provided for @loanTypeEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get loanTypeEducation;

  /// No description provided for @loanTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get loanTypeOther;

  /// No description provided for @loanName.
  ///
  /// In en, this message translates to:
  /// **'Loan name'**
  String get loanName;

  /// No description provided for @loanNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Maruti Brezza'**
  String get loanNameHint;

  /// No description provided for @lenderHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. HDFC Bank'**
  String get lenderHint;

  /// No description provided for @referenceNumber.
  ///
  /// In en, this message translates to:
  /// **'Reference number'**
  String get referenceNumber;

  /// No description provided for @referenceNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Sanction / loan ID'**
  String get referenceNumberHint;

  /// No description provided for @termsLabel.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get termsLabel;

  /// No description provided for @interestRate.
  ///
  /// In en, this message translates to:
  /// **'Interest rate'**
  String get interestRate;

  /// No description provided for @rateFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get rateFixed;

  /// No description provided for @rateFloating.
  ///
  /// In en, this message translates to:
  /// **'Floating'**
  String get rateFloating;

  /// No description provided for @payEmi.
  ///
  /// In en, this message translates to:
  /// **'Pay EMI'**
  String get payEmi;

  /// No description provided for @payExtra.
  ///
  /// In en, this message translates to:
  /// **'Pay Extra'**
  String get payExtra;

  /// No description provided for @closeLoan.
  ///
  /// In en, this message translates to:
  /// **'Close Loan'**
  String get closeLoan;

  /// No description provided for @progressUpper.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS'**
  String get progressUpper;

  /// No description provided for @totalUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get totalUpper;

  /// No description provided for @paidUpper.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get paidUpper;

  /// No description provided for @remainingUpper.
  ///
  /// In en, this message translates to:
  /// **'REMAINING'**
  String get remainingUpper;

  /// No description provided for @nextEmiDue.
  ///
  /// In en, this message translates to:
  /// **'NEXT EMI DUE'**
  String get nextEmiDue;

  /// No description provided for @interestRateUpper.
  ///
  /// In en, this message translates to:
  /// **'INTEREST RATE'**
  String get interestRateUpper;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT HISTORY'**
  String get paymentHistory;

  /// No description provided for @noPaymentsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No payments recorded'**
  String get noPaymentsRecorded;

  /// No description provided for @deleteLoanConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Loan?'**
  String get deleteLoanConfirm;

  /// No description provided for @deleteLoanBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete the loan and ALL linked payment transactions. This cannot be undone.'**
  String get deleteLoanBody;

  /// No description provided for @emiPaid.
  ///
  /// In en, this message translates to:
  /// **'EMI Paid'**
  String get emiPaid;

  /// No description provided for @extraPayment.
  ///
  /// In en, this message translates to:
  /// **'Extra Payment'**
  String get extraPayment;

  /// No description provided for @loanClosure.
  ///
  /// In en, this message translates to:
  /// **'Loan Closure'**
  String get loanClosure;

  /// No description provided for @confirmClosure.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM CLOSURE'**
  String get confirmClosure;

  /// No description provided for @confirmPayment.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM PAYMENT'**
  String get confirmPayment;

  /// No description provided for @amountUpper.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT'**
  String get amountUpper;

  /// No description provided for @dateUpper.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get dateUpper;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'NOTE (OPTIONAL)'**
  String get noteOptional;

  /// No description provided for @totalOutstandingDebt.
  ///
  /// In en, this message translates to:
  /// **'TOTAL OUTSTANDING DEBT'**
  String get totalOutstandingDebt;

  /// No description provided for @paidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidLabel;

  /// No description provided for @outstandingTitle.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstandingTitle;

  /// No description provided for @interestLabel.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get interestLabel;

  /// No description provided for @nextDue.
  ///
  /// In en, this message translates to:
  /// **'Next due'**
  String get nextDue;

  /// No description provided for @completedUpper.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completedUpper;

  /// No description provided for @lenderField.
  ///
  /// In en, this message translates to:
  /// **'Lender'**
  String get lenderField;

  /// No description provided for @loanTypeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get loanTypeHome;

  /// No description provided for @monthlyOutflow.
  ///
  /// In en, this message translates to:
  /// **'Monthly outflow'**
  String get monthlyOutflow;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get perMonth;

  /// No description provided for @tenure.
  ///
  /// In en, this message translates to:
  /// **'Tenure'**
  String get tenure;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @loanStartDate.
  ///
  /// In en, this message translates to:
  /// **'Loan start date'**
  String get loanStartDate;

  /// No description provided for @repaymentStart.
  ///
  /// In en, this message translates to:
  /// **'Repayment start'**
  String get repaymentStart;

  /// No description provided for @firstEmiOn.
  ///
  /// In en, this message translates to:
  /// **'First EMI on'**
  String get firstEmiOn;

  /// No description provided for @monthlyBillDate.
  ///
  /// In en, this message translates to:
  /// **'Monthly bill date'**
  String get monthlyBillDate;

  /// No description provided for @sourceAccount.
  ///
  /// In en, this message translates to:
  /// **'Source account'**
  String get sourceAccount;

  /// No description provided for @autoAddTransactions.
  ///
  /// In en, this message translates to:
  /// **'Auto-add transactions'**
  String get autoAddTransactions;

  /// No description provided for @autoAddTransactionsSub.
  ///
  /// In en, this message translates to:
  /// **'Post each EMI to \"Loan EMI\" category on its bill date'**
  String get autoAddTransactionsSub;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesLabel;

  /// No description provided for @loanNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Documentation · sanction letter ref · anything'**
  String get loanNotesHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @confirmAddLoan.
  ///
  /// In en, this message translates to:
  /// **'Confirm & add loan'**
  String get confirmAddLoan;

  /// No description provided for @percentPaid.
  ///
  /// In en, this message translates to:
  /// **'{pct}% Paid'**
  String percentPaid(String pct);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get navAnalytics;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @speedDialRecurring.
  ///
  /// In en, this message translates to:
  /// **'Add a Recurring Transaction'**
  String get speedDialRecurring;

  /// No description provided for @speedDialLoan.
  ///
  /// In en, this message translates to:
  /// **'Add a Loan'**
  String get speedDialLoan;

  /// No description provided for @speedDialInvestment.
  ///
  /// In en, this message translates to:
  /// **'Add an Investment'**
  String get speedDialInvestment;

  /// No description provided for @speedDialLendBorrow.
  ///
  /// In en, this message translates to:
  /// **'Lend / Borrow Money'**
  String get speedDialLendBorrow;

  /// No description provided for @moneyStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'MONEY STORIES'**
  String get moneyStoriesTitle;

  /// No description provided for @bubbleWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get bubbleWelcome;

  /// No description provided for @bubbleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get bubbleDaily;

  /// No description provided for @bubbleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get bubbleWeekly;

  /// No description provided for @bubbleMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get bubbleMonthly;

  /// No description provided for @bubbleYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get bubbleYearly;

  /// No description provided for @bubbleLoans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get bubbleLoans;

  /// No description provided for @bubbleInvestments.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get bubbleInvestments;

  /// No description provided for @bubbleLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get bubbleLedger;

  /// No description provided for @bubbleInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get bubbleInsights;

  /// No description provided for @storiesArchiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Stories Archive'**
  String get storiesArchiveTitle;

  /// No description provided for @storiesArchiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Every recap Kuber has made for you, newest first.'**
  String get storiesArchiveDesc;

  /// No description provided for @noStoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No stories yet'**
  String get noStoriesYet;

  /// No description provided for @keepUsingToSeeRecaps.
  ///
  /// In en, this message translates to:
  /// **'Keep using Kuber to see your recaps here.'**
  String get keepUsingToSeeRecaps;

  /// No description provided for @earlierThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Earlier this week'**
  String get earlierThisWeek;

  /// No description provided for @earlierThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Earlier this month'**
  String get earlierThisMonth;

  /// No description provided for @olderLabel.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get olderLabel;

  /// No description provided for @loadingOlderStories.
  ///
  /// In en, this message translates to:
  /// **'Loading older stories'**
  String get loadingOlderStories;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 min ago} other{{count} mins ago}}'**
  String minsAgo(num count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 hour ago} other{{count} hours ago}}'**
  String hoursAgo(num count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day ago} other{{count} days ago}}'**
  String daysAgo(num count);

  /// No description provided for @relativeToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String relativeToday(Object time);

  /// No description provided for @relativeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday, {time}'**
  String relativeYesterday(Object time);

  /// No description provided for @utilizedLabel.
  ///
  /// In en, this message translates to:
  /// **'utilized'**
  String get utilizedLabel;

  /// No description provided for @utilizedPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% Utilized'**
  String utilizedPct(Object pct);

  /// No description provided for @editWidgets.
  ///
  /// In en, this message translates to:
  /// **'Edit Widgets'**
  String get editWidgets;

  /// No description provided for @editHomeWidgets.
  ///
  /// In en, this message translates to:
  /// **'Edit Home Widgets'**
  String get editHomeWidgets;

  /// No description provided for @editHomeWidgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose and reorder Home widgets'**
  String get editHomeWidgetsDesc;

  /// No description provided for @editAnalyticsWidgets.
  ///
  /// In en, this message translates to:
  /// **'Edit Analytics Widgets'**
  String get editAnalyticsWidgets;

  /// No description provided for @editAnalyticsWidgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose and reorder Analytics widgets'**
  String get editAnalyticsWidgetsDesc;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'· All'**
  String get filterAll;

  /// No description provided for @filterToday.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get filterToday;

  /// No description provided for @filterThisWeek.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK'**
  String get filterThisWeek;

  /// No description provided for @filterLastWeek.
  ///
  /// In en, this message translates to:
  /// **'LAST WEEK'**
  String get filterLastWeek;

  /// No description provided for @filterThisMonth.
  ///
  /// In en, this message translates to:
  /// **'THIS MONTH'**
  String get filterThisMonth;

  /// No description provided for @filterLastMonth.
  ///
  /// In en, this message translates to:
  /// **'LAST MONTH'**
  String get filterLastMonth;

  /// No description provided for @filterThisYear.
  ///
  /// In en, this message translates to:
  /// **'THIS YEAR'**
  String get filterThisYear;

  /// No description provided for @filterCustom.
  ///
  /// In en, this message translates to:
  /// **'CUSTOM'**
  String get filterCustom;

  /// No description provided for @moreManageTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get moreManageTitle;

  /// No description provided for @moreToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get moreToolsTitle;

  /// No description provided for @moreAppTitle.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get moreAppTitle;

  /// No description provided for @moreTutorialTitle.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get moreTutorialTitle;

  /// No description provided for @moreHelpUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Help Us'**
  String get moreHelpUsTitle;

  /// No description provided for @moreAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get moreAboutTitle;

  /// No description provided for @moreSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get moreSearchTooltip;

  /// No description provided for @moreManageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your settings, tools and data'**
  String get moreManageSubtitle;

  /// No description provided for @menuAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get menuAccounts;

  /// No description provided for @menuAccountsDesc.
  ///
  /// In en, this message translates to:
  /// **'Your wallets and bank accounts'**
  String get menuAccountsDesc;

  /// No description provided for @menuCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get menuCategories;

  /// No description provided for @menuCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Organize your transactions'**
  String get menuCategoriesDesc;

  /// No description provided for @menuTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get menuTags;

  /// No description provided for @menuTagsDesc.
  ///
  /// In en, this message translates to:
  /// **'Organize the labels for your transactions'**
  String get menuTagsDesc;

  /// No description provided for @menuBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get menuBudgets;

  /// No description provided for @menuBudgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track and control your monthly spending'**
  String get menuBudgetsDesc;

  /// No description provided for @menuRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring Transactions'**
  String get menuRecurring;

  /// No description provided for @menuRecurringDesc.
  ///
  /// In en, this message translates to:
  /// **'Automated scheduled transactions'**
  String get menuRecurringDesc;

  /// No description provided for @menuLedger.
  ///
  /// In en, this message translates to:
  /// **'Lend / Borrow'**
  String get menuLedger;

  /// No description provided for @menuLedgerDesc.
  ///
  /// In en, this message translates to:
  /// **'Track money you lent or borrowed'**
  String get menuLedgerDesc;

  /// No description provided for @menuLoans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get menuLoans;

  /// No description provided for @menuLoansDesc.
  ///
  /// In en, this message translates to:
  /// **'Track EMIs and repayment progress'**
  String get menuLoansDesc;

  /// No description provided for @menuInvestments.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get menuInvestments;

  /// No description provided for @menuInvestmentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track portfolio value and growth'**
  String get menuInvestmentsDesc;

  /// No description provided for @menuAskKuber.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber (Beta)'**
  String get menuAskKuber;

  /// No description provided for @menuAskKuberDesc.
  ///
  /// In en, this message translates to:
  /// **'On-device smart assistant'**
  String get menuAskKuberDesc;

  /// No description provided for @menuCalculators.
  ///
  /// In en, this message translates to:
  /// **'Calculators & Tools'**
  String get menuCalculators;

  /// No description provided for @menuCalculatorsDesc.
  ///
  /// In en, this message translates to:
  /// **'EMI, SIP, salary, GST, split & more'**
  String get menuCalculatorsDesc;

  /// No description provided for @menuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get menuSettings;

  /// No description provided for @menuSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Theme, currency, and profile'**
  String get menuSettingsDesc;

  /// No description provided for @menuData.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get menuData;

  /// No description provided for @menuDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Export, import, automatic backups'**
  String get menuDataDesc;

  /// No description provided for @menuStoriesArchive.
  ///
  /// In en, this message translates to:
  /// **'Money Stories Archive'**
  String get menuStoriesArchive;

  /// No description provided for @menuStoriesArchiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Every recap, newest first'**
  String get menuStoriesArchiveDesc;

  /// No description provided for @menuWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get menuWidgets;

  /// No description provided for @menuWidgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets to keep Kuber in view'**
  String get menuWidgetsDesc;

  /// No description provided for @menuTroubleshoot.
  ///
  /// In en, this message translates to:
  /// **'Troubleshoot'**
  String get menuTroubleshoot;

  /// No description provided for @menuTroubleshootDesc.
  ///
  /// In en, this message translates to:
  /// **'Fix data and suggestion issues'**
  String get menuTroubleshootDesc;

  /// No description provided for @menuTutorial.
  ///
  /// In en, this message translates to:
  /// **'App Tutorial (Beta)'**
  String get menuTutorial;

  /// No description provided for @menuTutorialDesc.
  ///
  /// In en, this message translates to:
  /// **'Replay the feature walkthrough'**
  String get menuTutorialDesc;

  /// No description provided for @menuRateUs.
  ///
  /// In en, this message translates to:
  /// **'Rate Us on Play Store'**
  String get menuRateUs;

  /// No description provided for @menuRateUsDesc.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Kuber? Leave a review'**
  String get menuRateUsDesc;

  /// No description provided for @menuShareApp.
  ///
  /// In en, this message translates to:
  /// **'Share This App'**
  String get menuShareApp;

  /// No description provided for @menuShareAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Recommend Kuber to friends and family'**
  String get menuShareAppDesc;

  /// No description provided for @menuFeedback.
  ///
  /// In en, this message translates to:
  /// **'Submit a Feedback'**
  String get menuFeedback;

  /// No description provided for @menuFeedbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Report a bug or suggest a feature'**
  String get menuFeedbackDesc;

  /// No description provided for @menuAbout.
  ///
  /// In en, this message translates to:
  /// **'About Kuber'**
  String get menuAbout;

  /// No description provided for @menuAboutDesc.
  ///
  /// In en, this message translates to:
  /// **'Vision, origin, and developer'**
  String get menuAboutDesc;

  /// No description provided for @menuPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get menuPermissions;

  /// No description provided for @menuPermissionsDesc.
  ///
  /// In en, this message translates to:
  /// **'App limits and security'**
  String get menuPermissionsDesc;

  /// No description provided for @menuDevTools.
  ///
  /// In en, this message translates to:
  /// **'Dev Tools'**
  String get menuDevTools;

  /// No description provided for @menuDevToolsDesc.
  ///
  /// In en, this message translates to:
  /// **'Developer-only tools'**
  String get menuDevToolsDesc;

  /// No description provided for @madeInIndia.
  ///
  /// In en, this message translates to:
  /// **'Made with {heart} in India'**
  String madeInIndia(Object heart);

  /// No description provided for @madeInIndiaVersion.
  ///
  /// In en, this message translates to:
  /// **'Made with {heart} in India · v{version}'**
  String madeInIndiaVersion(Object heart, Object version);

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'Manage your expenses like never before. Kuber is a beautifully simple expense manager, made with love in India. Download it here: https://play.google.com/store/apps/details?id=com.grs.kuber'**
  String get shareMessage;

  /// No description provided for @menuManageSpaces.
  ///
  /// In en, this message translates to:
  /// **'8 spaces'**
  String get menuManageSpaces;

  /// No description provided for @menuHelpUsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to support'**
  String get menuHelpUsHint;

  /// No description provided for @menuRateKuber.
  ///
  /// In en, this message translates to:
  /// **'Rate Kuber'**
  String get menuRateKuber;

  /// No description provided for @menuShare.
  ///
  /// In en, this message translates to:
  /// **'Refer'**
  String get menuShare;

  /// No description provided for @menuFeedbackShort.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get menuFeedbackShort;

  /// No description provided for @menuAppTutorialShort.
  ///
  /// In en, this message translates to:
  /// **'App Tutorial'**
  String get menuAppTutorialShort;

  /// No description provided for @menuNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get menuNotifications;

  /// No description provided for @menuNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Recent alerts and reminders'**
  String get menuNotificationsDesc;

  /// No description provided for @manageCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage\nCategories'**
  String get manageCategoriesTitle;

  /// No description provided for @addCategoryGroup.
  ///
  /// In en, this message translates to:
  /// **'Add Category/Group'**
  String get addCategoryGroup;

  /// No description provided for @noCategoriesYet.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategoriesYet;

  /// No description provided for @createCategoriesToOrganize.
  ///
  /// In en, this message translates to:
  /// **'Create categories to organize your expenses'**
  String get createCategoriesToOrganize;

  /// No description provided for @searchCategoriesGroups.
  ///
  /// In en, this message translates to:
  /// **'Search categories and groups...'**
  String get searchCategoriesGroups;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @noCategoriesGroupsMatch.
  ///
  /// In en, this message translates to:
  /// **'No categories or groups match \"{query}\".'**
  String noCategoriesGroupsMatch(Object query);

  /// No description provided for @ungroupedLabel.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get ungroupedLabel;

  /// No description provided for @categoryGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Category group'**
  String get categoryGroupLabel;

  /// No description provided for @editGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit group'**
  String get editGroupLabel;

  /// No description provided for @deleteGroupLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get deleteGroupLabel;

  /// No description provided for @groupAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This group already exists'**
  String get groupAlreadyExists;

  /// No description provided for @groupNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Group name cannot be empty'**
  String get groupNameEmpty;

  /// No description provided for @addNewHeader.
  ///
  /// In en, this message translates to:
  /// **'Add New'**
  String get addNewHeader;

  /// No description provided for @addClassifyDesc.
  ///
  /// In en, this message translates to:
  /// **'Classify your transactions for better tracking'**
  String get addClassifyDesc;

  /// No description provided for @addGroupHeader.
  ///
  /// In en, this message translates to:
  /// **'Add Group'**
  String get addGroupHeader;

  /// No description provided for @addGroupDesc.
  ///
  /// In en, this message translates to:
  /// **'Organize categories into sections for better clarity'**
  String get addGroupDesc;

  /// No description provided for @manageTagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage\nTags'**
  String get manageTagsTitle;

  /// No description provided for @addTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get addTagLabel;

  /// No description provided for @noTagsYet.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get noTagsYet;

  /// No description provided for @createTagsToLabel.
  ///
  /// In en, this message translates to:
  /// **'Create tags to label transactions (e.g. #trip, #work)'**
  String get createTagsToLabel;

  /// No description provided for @searchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags...'**
  String get searchTags;

  /// No description provided for @noTagsMatch.
  ///
  /// In en, this message translates to:
  /// **'No tags match \"{query}\".'**
  String noTagsMatch(Object query);

  /// No description provided for @editTag.
  ///
  /// In en, this message translates to:
  /// **'Edit Tag'**
  String get editTag;

  /// No description provided for @deleteTag.
  ///
  /// In en, this message translates to:
  /// **'Delete Tag'**
  String get deleteTag;

  /// No description provided for @tagNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tag name cannot be empty'**
  String get tagNameEmpty;

  /// No description provided for @tagAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This tag already exists'**
  String get tagAlreadyExists;

  /// No description provided for @recurringTitle.
  ///
  /// In en, this message translates to:
  /// **'Recurring\nTransactions'**
  String get recurringTitle;

  /// No description provided for @recurringDesc.
  ///
  /// In en, this message translates to:
  /// **'Automate your regular income and expenses'**
  String get recurringDesc;

  /// No description provided for @addRule.
  ///
  /// In en, this message translates to:
  /// **'Add Rule'**
  String get addRule;

  /// No description provided for @noRulesYet.
  ///
  /// In en, this message translates to:
  /// **'No recurring rules yet'**
  String get noRulesYet;

  /// No description provided for @createRulesToAutomate.
  ///
  /// In en, this message translates to:
  /// **'Create a rule to automate rent, salary, SIPs etc.'**
  String get createRulesToAutomate;

  /// No description provided for @activeRules.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE RULES'**
  String get activeRules;

  /// No description provided for @pausedRules.
  ///
  /// In en, this message translates to:
  /// **'PAUSED RULES'**
  String get pausedRules;

  /// No description provided for @editRule.
  ///
  /// In en, this message translates to:
  /// **'Edit Rule'**
  String get editRule;

  /// No description provided for @ruleName.
  ///
  /// In en, this message translates to:
  /// **'Rule name'**
  String get ruleName;

  /// No description provided for @ruleAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get ruleAmount;

  /// No description provided for @ruleFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get ruleFrequency;

  /// No description provided for @nextProcessDate.
  ///
  /// In en, this message translates to:
  /// **'Next process date'**
  String get nextProcessDate;

  /// No description provided for @deleteRuleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Rule?'**
  String get deleteRuleConfirm;

  /// No description provided for @deleteRuleBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete the recurring rule. Existing transactions created by this rule will not be deleted.'**
  String get deleteRuleBody;

  /// No description provided for @rulePaused.
  ///
  /// In en, this message translates to:
  /// **'Rule paused'**
  String get rulePaused;

  /// No description provided for @ruleResumed.
  ///
  /// In en, this message translates to:
  /// **'Rule resumed'**
  String get ruleResumed;

  /// No description provided for @ledgerTitle.
  ///
  /// In en, this message translates to:
  /// **'Lend / Borrow'**
  String get ledgerTitle;

  /// No description provided for @ledgerDesc.
  ///
  /// In en, this message translates to:
  /// **'Track money you lent to or borrowed from others'**
  String get ledgerDesc;

  /// No description provided for @addEntry.
  ///
  /// In en, this message translates to:
  /// **'Add Entry'**
  String get addEntry;

  /// No description provided for @noLedgerYet.
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get noLedgerYet;

  /// No description provided for @createLedgerToTrack.
  ///
  /// In en, this message translates to:
  /// **'Tap + to track money you lend or borrow'**
  String get createLedgerToTrack;

  /// No description provided for @whoOwes.
  ///
  /// In en, this message translates to:
  /// **'WHO OWES'**
  String get whoOwes;

  /// No description provided for @youOweLabel.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get youOweLabel;

  /// No description provided for @owesYouLabel.
  ///
  /// In en, this message translates to:
  /// **'Owes you'**
  String get owesYouLabel;

  /// No description provided for @settledLabel.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settledLabel;

  /// No description provided for @settleUp.
  ///
  /// In en, this message translates to:
  /// **'Settle Up'**
  String get settleUp;

  /// No description provided for @deleteEntryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry?'**
  String get deleteEntryConfirm;

  /// No description provided for @deleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete this entry and all its payments. This cannot be undone.'**
  String get deleteEntryBody;

  /// No description provided for @investmentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get investmentsTitle;

  /// No description provided for @investmentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Track your portfolio value, contributions and growth'**
  String get investmentsDesc;

  /// No description provided for @addInvestment.
  ///
  /// In en, this message translates to:
  /// **'Add Investment'**
  String get addInvestment;

  /// No description provided for @noInvestmentsYet.
  ///
  /// In en, this message translates to:
  /// **'No investments yet'**
  String get noInvestmentsYet;

  /// No description provided for @createInvestmentToTrack.
  ///
  /// In en, this message translates to:
  /// **'Tap + to track your SIPs, mutual funds, stocks etc.'**
  String get createInvestmentToTrack;

  /// No description provided for @portfolioValue.
  ///
  /// In en, this message translates to:
  /// **'PORTFOLIO VALUE'**
  String get portfolioValue;

  /// No description provided for @totalInvested.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INVESTED'**
  String get totalInvested;

  /// No description provided for @gainLoss.
  ///
  /// In en, this message translates to:
  /// **'GAIN / LOSS'**
  String get gainLoss;

  /// No description provided for @deleteInvestmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Investment?'**
  String get deleteInvestmentConfirm;

  /// No description provided for @deleteInvestmentBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete the investment record and all its transactions.'**
  String get deleteInvestmentBody;

  /// No description provided for @troubleshootTitle.
  ///
  /// In en, this message translates to:
  /// **'Troubleshoot'**
  String get troubleshootTitle;

  /// No description provided for @troubleshootDesc.
  ///
  /// In en, this message translates to:
  /// **'Fix data inconsistency and suggestion issues.'**
  String get troubleshootDesc;

  /// No description provided for @rebuildSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Rebuild Suggestions'**
  String get rebuildSuggestions;

  /// No description provided for @rebuildSuggestionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Regenerates transaction autocompletes based on your history.'**
  String get rebuildSuggestionsDesc;

  /// No description provided for @suggestionsRebuilt.
  ///
  /// In en, this message translates to:
  /// **'Suggestions rebuilt successfully'**
  String get suggestionsRebuilt;

  /// No description provided for @cleanOrphans.
  ///
  /// In en, this message translates to:
  /// **'Clean Orphaned Data'**
  String get cleanOrphans;

  /// No description provided for @cleanOrphansDesc.
  ///
  /// In en, this message translates to:
  /// **'Removes transactions linked to deleted categories or accounts.'**
  String get cleanOrphansDesc;

  /// No description provided for @orphansCleaned.
  ///
  /// In en, this message translates to:
  /// **'Orphaned data cleaned up'**
  String get orphansCleaned;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear App Cache'**
  String get clearCache;

  /// No description provided for @clearCacheDesc.
  ///
  /// In en, this message translates to:
  /// **'Clears temporary files and rebuilds internal database indexes.'**
  String get clearCacheDesc;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Cache cleared successfully'**
  String get cacheCleared;

  /// No description provided for @aboutKuberHeader.
  ///
  /// In en, this message translates to:
  /// **'About Kuber'**
  String get aboutKuberHeader;

  /// No description provided for @aboutKuberDesc.
  ///
  /// In en, this message translates to:
  /// **'Kuber is a beautifully simple, offline-first personal finance tracker.'**
  String get aboutKuberDesc;

  /// No description provided for @privacyPromise.
  ///
  /// In en, this message translates to:
  /// **'Privacy Promise'**
  String get privacyPromise;

  /// No description provided for @privacyPromiseDesc.
  ///
  /// In en, this message translates to:
  /// **'Your data never leaves your device. No analytics, no tracking, no cloud sync.'**
  String get privacyPromiseDesc;

  /// No description provided for @openSource.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get openSource;

  /// No description provided for @openSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Built with open technologies, fully transparent and auditable.'**
  String get openSourceDesc;

  /// No description provided for @developerNote.
  ///
  /// In en, this message translates to:
  /// **'Note from the Developer'**
  String get developerNote;

  /// No description provided for @developerNoteDesc.
  ///
  /// In en, this message translates to:
  /// **'Kuber is built with love to solve personal finance tracking. Thank you for using it!'**
  String get developerNoteDesc;

  /// No description provided for @permissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissionsTitle;

  /// No description provided for @permissionsDesc.
  ///
  /// In en, this message translates to:
  /// **'App access requirements and security limits.'**
  String get permissionsDesc;

  /// No description provided for @storagePermission.
  ///
  /// In en, this message translates to:
  /// **'Storage Access'**
  String get storagePermission;

  /// No description provided for @storagePermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Required to pick attachment images, PDFs and write backups to your device.'**
  String get storagePermissionDesc;

  /// No description provided for @biometricPermission.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication'**
  String get biometricPermission;

  /// No description provided for @biometricPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional. Used for unlocking Kuber securely using Face ID or fingerprint.'**
  String get biometricPermissionDesc;

  /// No description provided for @networkPermission.
  ///
  /// In en, this message translates to:
  /// **'Network Access'**
  String get networkPermission;

  /// No description provided for @networkPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Only used to fetch live currency conversion rates. App works 100% offline.'**
  String get networkPermissionDesc;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedbackTitle;

  /// No description provided for @feedbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Report issues, suggest features, or say hi!'**
  String get feedbackDesc;

  /// No description provided for @feedbackType.
  ///
  /// In en, this message translates to:
  /// **'FEEDBACK TYPE'**
  String get feedbackType;

  /// No description provided for @feedbackTypeBug.
  ///
  /// In en, this message translates to:
  /// **'Bug Report'**
  String get feedbackTypeBug;

  /// No description provided for @feedbackTypeFeature.
  ///
  /// In en, this message translates to:
  /// **'Feature Request'**
  String get feedbackTypeFeature;

  /// No description provided for @feedbackTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get feedbackTypeOther;

  /// No description provided for @feedbackMessage.
  ///
  /// In en, this message translates to:
  /// **'YOUR MESSAGE'**
  String get feedbackMessage;

  /// No description provided for @feedbackMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Explain the issue or your suggestion in detail...'**
  String get feedbackMessageHint;

  /// No description provided for @submitFeedback.
  ///
  /// In en, this message translates to:
  /// **'Submit Feedback'**
  String get submitFeedback;

  /// No description provided for @feedbackThankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback!'**
  String get feedbackThankYou;

  /// No description provided for @feedbackMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your message first'**
  String get feedbackMessageRequired;

  /// No description provided for @dataManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagementTitle;

  /// No description provided for @dataManagementDesc.
  ///
  /// In en, this message translates to:
  /// **'Export, import, and manage your data.'**
  String get dataManagementDesc;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// No description provided for @exportDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Export all transactions, accounts and settings to JSON.'**
  String get exportDataDesc;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get importData;

  /// No description provided for @importDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Import a previously exported JSON backup file.'**
  String get importDataDesc;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @clearAllDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Permanently deletes all transactions, accounts and settings from this device. Cannot be undone.'**
  String get clearAllDataDesc;

  /// No description provided for @clearDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data?'**
  String get clearDataConfirm;

  /// No description provided for @clearDataConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all your transactions, accounts, budgets, and settings. This action is irreversible. Type DELETE to confirm.'**
  String get clearDataConfirmBody;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get backupTitle;

  /// No description provided for @backupDesc.
  ///
  /// In en, this message translates to:
  /// **'Create manual backups or schedule automatic backups.'**
  String get backupDesc;

  /// No description provided for @lentBorrowedTitle.
  ///
  /// In en, this message translates to:
  /// **'Lent &\nBorrowed'**
  String get lentBorrowedTitle;

  /// No description provided for @noLedgerEntries.
  ///
  /// In en, this message translates to:
  /// **'No ledger entries yet'**
  String get noLedgerEntries;

  /// No description provided for @ledgerEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap + to record a lend or borrow'**
  String get ledgerEmptyDesc;

  /// No description provided for @settledUpper.
  ///
  /// In en, this message translates to:
  /// **'SETTLED'**
  String get settledUpper;

  /// No description provided for @lentLabel.
  ///
  /// In en, this message translates to:
  /// **'Lent'**
  String get lentLabel;

  /// No description provided for @borrowedLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get borrowedLabel;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get editEntry;

  /// No description provided for @newEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get newEntry;

  /// No description provided for @amountLent.
  ///
  /// In en, this message translates to:
  /// **'Amount lent'**
  String get amountLent;

  /// No description provided for @amountBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Amount borrowed'**
  String get amountBorrowed;

  /// No description provided for @personLabel.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get personLabel;

  /// No description provided for @whoHint.
  ///
  /// In en, this message translates to:
  /// **'Who?'**
  String get whoHint;

  /// No description provided for @fromAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get fromAccountLabel;

  /// No description provided for @toAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'To account'**
  String get toAccountLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @lentOn.
  ///
  /// In en, this message translates to:
  /// **'Lent on'**
  String get lentOn;

  /// No description provided for @borrowedOn.
  ///
  /// In en, this message translates to:
  /// **'Borrowed on'**
  String get borrowedOn;

  /// No description provided for @expectedReturn.
  ///
  /// In en, this message translates to:
  /// **'Expected return'**
  String get expectedReturn;

  /// No description provided for @ledgerNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Context, IOU ref, anything'**
  String get ledgerNotesHint;

  /// No description provided for @addToLedger.
  ///
  /// In en, this message translates to:
  /// **'Add to ledger'**
  String get addToLedger;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @expectedOn.
  ///
  /// In en, this message translates to:
  /// **'Expected on'**
  String get expectedOn;

  /// No description provided for @lentTransaction.
  ///
  /// In en, this message translates to:
  /// **'LENT TRANSACTION'**
  String get lentTransaction;

  /// No description provided for @borrowedTransaction.
  ///
  /// In en, this message translates to:
  /// **'BORROWED TRANSACTION'**
  String get borrowedTransaction;

  /// No description provided for @addPayment.
  ///
  /// In en, this message translates to:
  /// **'Add Payment'**
  String get addPayment;

  /// No description provided for @markSettled.
  ///
  /// In en, this message translates to:
  /// **'Mark Settled'**
  String get markSettled;

  /// No description provided for @repaymentProgress.
  ///
  /// In en, this message translates to:
  /// **'REPAYMENT PROGRESS'**
  String get repaymentProgress;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'DUE DATE'**
  String get dueDate;

  /// No description provided for @markSettledConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark as Settled?'**
  String get markSettledConfirm;

  /// No description provided for @markSettledBody.
  ///
  /// In en, this message translates to:
  /// **'This will record the remaining amount as a payment and mark this entry as settled.'**
  String get markSettledBody;

  /// No description provided for @settleLabel.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get settleLabel;

  /// No description provided for @deleteLedgerConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Ledger Entry?'**
  String get deleteLedgerConfirm;

  /// No description provided for @deleteLedgerBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete the entry and ALL linked transactions. This cannot be undone.'**
  String get deleteLedgerBody;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment Received'**
  String get paymentReceived;

  /// No description provided for @paymentMade.
  ///
  /// In en, this message translates to:
  /// **'Payment Made'**
  String get paymentMade;

  /// No description provided for @recordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get recordPayment;

  /// No description provided for @recordPaymentUpper.
  ///
  /// In en, this message translates to:
  /// **'RECORD PAYMENT'**
  String get recordPaymentUpper;

  /// No description provided for @netPosition.
  ///
  /// In en, this message translates to:
  /// **'NET POSITION'**
  String get netPosition;

  /// No description provided for @youWillReceive.
  ///
  /// In en, this message translates to:
  /// **'You will receive'**
  String get youWillReceive;

  /// No description provided for @youOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get youOwe;

  /// No description provided for @noDueDate.
  ///
  /// In en, this message translates to:
  /// **'NO DUE DATE'**
  String get noDueDate;

  /// No description provided for @lentUpper.
  ///
  /// In en, this message translates to:
  /// **'LENT'**
  String get lentUpper;

  /// No description provided for @borrowedUpper.
  ///
  /// In en, this message translates to:
  /// **'BORROWED'**
  String get borrowedUpper;

  /// No description provided for @ledgerDuplicateWarningLent.
  ///
  /// In en, this message translates to:
  /// **'An active lent entry for {person} already exists. Are you sure you want to create a new one?'**
  String ledgerDuplicateWarningLent(String person);

  /// No description provided for @ledgerDuplicateWarningBorrow.
  ///
  /// In en, this message translates to:
  /// **'An active borrow entry for {person} already exists. Are you sure you want to create a new one?'**
  String ledgerDuplicateWarningBorrow(String person);

  /// No description provided for @ledgerEvensOut.
  ///
  /// In en, this message translates to:
  /// **'evens out'**
  String get ledgerEvensOut;

  /// No description provided for @ledgerInYourFavour.
  ///
  /// In en, this message translates to:
  /// **'in your favour'**
  String get ledgerInYourFavour;

  /// No description provided for @ledgerOwedToOthers.
  ///
  /// In en, this message translates to:
  /// **'owed to others'**
  String get ledgerOwedToOthers;

  /// No description provided for @ledgerActiveEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active entry} other{{count} active entries}}'**
  String ledgerActiveEntries(int count);

  /// No description provided for @ledgerNoOne.
  ///
  /// In en, this message translates to:
  /// **'no one'**
  String get ledgerNoOne;

  /// No description provided for @ledgerAcrossPeople.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{across 1 person} other{across {count} people}}'**
  String ledgerAcrossPeople(int count);

  /// No description provided for @settledOnUpper.
  ///
  /// In en, this message translates to:
  /// **'SETTLED {date}'**
  String settledOnUpper(String date);

  /// No description provided for @dueOnUpper.
  ///
  /// In en, this message translates to:
  /// **'DUE {date}'**
  String dueOnUpper(String date);

  /// No description provided for @overdueLower.
  ///
  /// In en, this message translates to:
  /// **'overdue'**
  String get overdueLower;

  /// No description provided for @pctReceived.
  ///
  /// In en, this message translates to:
  /// **'{pct}% received'**
  String pctReceived(String pct);

  /// No description provided for @pctPaidBack.
  ///
  /// In en, this message translates to:
  /// **'{pct}% paid back'**
  String pctPaidBack(String pct);

  /// No description provided for @amountRemaining.
  ///
  /// In en, this message translates to:
  /// **'{amount} remaining'**
  String amountRemaining(String amount);

  /// No description provided for @errorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {details}'**
  String errorWithDetails(String details);

  /// No description provided for @notSetTapToAdd.
  ///
  /// In en, this message translates to:
  /// **'Not set · tap to add'**
  String get notSetTapToAdd;

  /// No description provided for @inDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{in 1 day} other{in {count} days}}'**
  String inDays(int count);

  /// No description provided for @createdOnUpper.
  ///
  /// In en, this message translates to:
  /// **'CREATED {date}'**
  String createdOnUpper(String date);

  /// No description provided for @noInvestments.
  ///
  /// In en, this message translates to:
  /// **'No investments tracked'**
  String get noInvestments;

  /// No description provided for @investmentsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first investment'**
  String get investmentsEmptyDesc;

  /// No description provided for @allInvestmentsUpper.
  ///
  /// In en, this message translates to:
  /// **'ALL INVESTMENTS'**
  String get allInvestmentsUpper;

  /// No description provided for @invTypeSip.
  ///
  /// In en, this message translates to:
  /// **'SIP'**
  String get invTypeSip;

  /// No description provided for @invTypeMutualFund.
  ///
  /// In en, this message translates to:
  /// **'Mutual Fund'**
  String get invTypeMutualFund;

  /// No description provided for @invTypeStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get invTypeStocks;

  /// No description provided for @invTypeGold.
  ///
  /// In en, this message translates to:
  /// **'Gold/Silver'**
  String get invTypeGold;

  /// No description provided for @invTypeFd.
  ///
  /// In en, this message translates to:
  /// **'FD'**
  String get invTypeFd;

  /// No description provided for @invTypeRd.
  ///
  /// In en, this message translates to:
  /// **'RD'**
  String get invTypeRd;

  /// No description provided for @invTypeCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get invTypeCrypto;

  /// No description provided for @invTypeTrading.
  ///
  /// In en, this message translates to:
  /// **'Trading'**
  String get invTypeTrading;

  /// No description provided for @invTypeRealEstate.
  ///
  /// In en, this message translates to:
  /// **'Real Estate'**
  String get invTypeRealEstate;

  /// No description provided for @invTypeEtf.
  ///
  /// In en, this message translates to:
  /// **'ETF'**
  String get invTypeEtf;

  /// No description provided for @invTypeBonds.
  ///
  /// In en, this message translates to:
  /// **'Bonds'**
  String get invTypeBonds;

  /// No description provided for @invTypeCollectible.
  ///
  /// In en, this message translates to:
  /// **'Collectible'**
  String get invTypeCollectible;

  /// No description provided for @invTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get invTypeOther;

  /// No description provided for @editInvestment.
  ///
  /// In en, this message translates to:
  /// **'Edit investment'**
  String get editInvestment;

  /// No description provided for @newInvestment.
  ///
  /// In en, this message translates to:
  /// **'New investment'**
  String get newInvestment;

  /// No description provided for @investmentName.
  ///
  /// In en, this message translates to:
  /// **'Investment name'**
  String get investmentName;

  /// No description provided for @valueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get valueLabel;

  /// No description provided for @totalInvestedInclNew.
  ///
  /// In en, this message translates to:
  /// **'Total invested (incl. new contribution)'**
  String get totalInvestedInclNew;

  /// No description provided for @investedAmountInitial.
  ///
  /// In en, this message translates to:
  /// **'Invested amount (initial)'**
  String get investedAmountInitial;

  /// No description provided for @autoDebitSip.
  ///
  /// In en, this message translates to:
  /// **'Auto-debit SIP'**
  String get autoDebitSip;

  /// No description provided for @enableAutoDebitSip.
  ///
  /// In en, this message translates to:
  /// **'Enable auto-debit SIP'**
  String get enableAutoDebitSip;

  /// No description provided for @automateMonthlyContrib.
  ///
  /// In en, this message translates to:
  /// **'Automate your monthly contributions'**
  String get automateMonthlyContrib;

  /// No description provided for @monthlySipAmount.
  ///
  /// In en, this message translates to:
  /// **'Monthly SIP amount'**
  String get monthlySipAmount;

  /// No description provided for @sipDate.
  ///
  /// In en, this message translates to:
  /// **'SIP date'**
  String get sipDate;

  /// No description provided for @debitedFrom.
  ///
  /// In en, this message translates to:
  /// **'Debited from'**
  String get debitedFrom;

  /// No description provided for @optionalContext.
  ///
  /// In en, this message translates to:
  /// **'Optional context'**
  String get optionalContext;

  /// No description provided for @addContribution.
  ///
  /// In en, this message translates to:
  /// **'Add Contribution'**
  String get addContribution;

  /// No description provided for @updateValue.
  ///
  /// In en, this message translates to:
  /// **'Update Value'**
  String get updateValue;

  /// No description provided for @investedUpper.
  ///
  /// In en, this message translates to:
  /// **'INVESTED'**
  String get investedUpper;

  /// No description provided for @currentUpper.
  ///
  /// In en, this message translates to:
  /// **'CURRENT'**
  String get currentUpper;

  /// No description provided for @gainLossUpper.
  ///
  /// In en, this message translates to:
  /// **'GAIN/LOSS'**
  String get gainLossUpper;

  /// No description provided for @sipConfiguration.
  ///
  /// In en, this message translates to:
  /// **'SIP CONFIGURATION'**
  String get sipConfiguration;

  /// No description provided for @monthlySip.
  ///
  /// In en, this message translates to:
  /// **'Monthly SIP'**
  String get monthlySip;

  /// No description provided for @strategyNotes.
  ///
  /// In en, this message translates to:
  /// **'STRATEGY NOTES'**
  String get strategyNotes;

  /// No description provided for @contributionHistory.
  ///
  /// In en, this message translates to:
  /// **'CONTRIBUTION HISTORY'**
  String get contributionHistory;

  /// No description provided for @noContributions.
  ///
  /// In en, this message translates to:
  /// **'No contributions recorded'**
  String get noContributions;

  /// No description provided for @updateCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Update Current Value'**
  String get updateCurrentValue;

  /// No description provided for @updateLabel.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateLabel;

  /// No description provided for @contributionLabel.
  ///
  /// In en, this message translates to:
  /// **'Contribution'**
  String get contributionLabel;

  /// No description provided for @recordContributionUpper.
  ///
  /// In en, this message translates to:
  /// **'RECORD CONTRIBUTION'**
  String get recordContributionUpper;

  /// No description provided for @noteOptionalUpper.
  ///
  /// In en, this message translates to:
  /// **'NOTE (OPTIONAL)'**
  String get noteOptionalUpper;

  /// No description provided for @assetAllocation.
  ///
  /// In en, this message translates to:
  /// **'ASSET ALLOCATION'**
  String get assetAllocation;

  /// No description provided for @investmentNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Nifty 50 Index Fund'**
  String get investmentNameHint;

  /// No description provided for @sipAmountPrefix.
  ///
  /// In en, this message translates to:
  /// **'SIP {amount}'**
  String sipAmountPrefix(String amount);

  /// No description provided for @monthlySipValue.
  ///
  /// In en, this message translates to:
  /// **'{amount} on {day}th'**
  String monthlySipValue(String amount, String day);

  /// No description provided for @addRecurring.
  ///
  /// In en, this message translates to:
  /// **'Add Recurring'**
  String get addRecurring;

  /// No description provided for @noRecurring.
  ///
  /// In en, this message translates to:
  /// **'No recurring transactions'**
  String get noRecurring;

  /// No description provided for @recurringEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Automate subscriptions and repeated payments'**
  String get recurringEmptyDesc;

  /// No description provided for @rulesUpper.
  ///
  /// In en, this message translates to:
  /// **'RULES'**
  String get rulesUpper;

  /// No description provided for @recentlyProcessed.
  ///
  /// In en, this message translates to:
  /// **'RECENTLY PROCESSED'**
  String get recentlyProcessed;

  /// No description provided for @freqDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get freqDaily;

  /// No description provided for @freqWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get freqWeekly;

  /// No description provided for @freqBiweekly.
  ///
  /// In en, this message translates to:
  /// **'Biweekly'**
  String get freqBiweekly;

  /// No description provided for @freqMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get freqMonthly;

  /// No description provided for @freqQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get freqQuarterly;

  /// No description provided for @freqYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get freqYearly;

  /// No description provided for @freqCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get freqCustom;

  /// No description provided for @editRecurring.
  ///
  /// In en, this message translates to:
  /// **'Edit recurring'**
  String get editRecurring;

  /// No description provided for @newRecurring.
  ///
  /// In en, this message translates to:
  /// **'New recurring'**
  String get newRecurring;

  /// No description provided for @transactionLabel.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transactionLabel;

  /// No description provided for @amountTitle.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountTitle;

  /// No description provided for @recurringNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name (e.g. Netflix, Rent)'**
  String get recurringNameHint;

  /// No description provided for @whereLabel.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get whereLabel;

  /// No description provided for @scheduleSublabel.
  ///
  /// In en, this message translates to:
  /// **'When this transaction repeats'**
  String get scheduleSublabel;

  /// No description provided for @frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequencyLabel;

  /// No description provided for @everyLabel.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get everyLabel;

  /// No description provided for @daysLabel.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysLabel;

  /// No description provided for @startsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts on'**
  String get startsOn;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endsLabel.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get endsLabel;

  /// No description provided for @neverLabel.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get neverLabel;

  /// No description provided for @afterN.
  ///
  /// In en, this message translates to:
  /// **'After N'**
  String get afterN;

  /// No description provided for @onDate.
  ///
  /// In en, this message translates to:
  /// **'On date'**
  String get onDate;

  /// No description provided for @afterLabel.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get afterLabel;

  /// No description provided for @occurrencesLabel.
  ///
  /// In en, this message translates to:
  /// **'occurrences'**
  String get occurrencesLabel;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @recurringNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional · context, reference, anything'**
  String get recurringNotesHint;

  /// No description provided for @saveRecurring.
  ///
  /// In en, this message translates to:
  /// **'Save recurring'**
  String get saveRecurring;

  /// No description provided for @nextOccurrenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Next occurrence'**
  String get nextOccurrenceLabel;

  /// No description provided for @cadenceDaily.
  ///
  /// In en, this message translates to:
  /// **'then every day'**
  String get cadenceDaily;

  /// No description provided for @cadenceWeekly.
  ///
  /// In en, this message translates to:
  /// **'then every week'**
  String get cadenceWeekly;

  /// No description provided for @cadenceBiweekly.
  ///
  /// In en, this message translates to:
  /// **'then every 2 weeks'**
  String get cadenceBiweekly;

  /// No description provided for @cadenceMonthly.
  ///
  /// In en, this message translates to:
  /// **'then every month'**
  String get cadenceMonthly;

  /// No description provided for @cadenceYearly.
  ///
  /// In en, this message translates to:
  /// **'then every year'**
  String get cadenceYearly;

  /// No description provided for @cadenceCustom.
  ///
  /// In en, this message translates to:
  /// **'then every custom interval'**
  String get cadenceCustom;

  /// No description provided for @activeUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get activeUpper;

  /// No description provided for @activeCustomUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE • CUSTOM'**
  String get activeCustomUpper;

  /// No description provided for @pausedUpper.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get pausedUpper;

  /// No description provided for @freqEveryNDays.
  ///
  /// In en, this message translates to:
  /// **'Every {count} days'**
  String freqEveryNDays(String count);

  /// No description provided for @recurringAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'RECURRING {type} AMOUNT'**
  String recurringAmountLabel(String type);

  /// No description provided for @frequencyUpper.
  ///
  /// In en, this message translates to:
  /// **'FREQUENCY'**
  String get frequencyUpper;

  /// No description provided for @deleteAutomationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete automation?'**
  String get deleteAutomationConfirm;

  /// No description provided for @deleteAutomationBody.
  ///
  /// In en, this message translates to:
  /// **'The recurring rule for \"{name}\" will be permanently deleted.'**
  String deleteAutomationBody(String name);

  /// No description provided for @monthlyAutomationCost.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY AUTOMATION COST'**
  String get monthlyAutomationCost;

  /// No description provided for @upcomingCharges.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING CHARGES'**
  String get upcomingCharges;

  /// No description provided for @todayUpper.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get todayUpper;

  /// No description provided for @tomorrowUpper.
  ///
  /// In en, this message translates to:
  /// **'TOMORROW'**
  String get tomorrowUpper;

  /// No description provided for @yesterdayUpper.
  ///
  /// In en, this message translates to:
  /// **'YESTERDAY'**
  String get yesterdayUpper;

  /// No description provided for @inDaysUpper.
  ///
  /// In en, this message translates to:
  /// **'IN {count} DAYS'**
  String inDaysUpper(String count);

  /// No description provided for @nextChargeLabel.
  ///
  /// In en, this message translates to:
  /// **'Next charge'**
  String get nextChargeLabel;

  /// No description provided for @backingUpAuto.
  ///
  /// In en, this message translates to:
  /// **'Backing up automatically'**
  String get backingUpAuto;

  /// No description provided for @processingRecurring.
  ///
  /// In en, this message translates to:
  /// **'Processing Recurring'**
  String get processingRecurring;

  /// No description provided for @savingCopyToFolder.
  ///
  /// In en, this message translates to:
  /// **'Saving a copy to your chosen folder.'**
  String get savingCopyToFolder;

  /// No description provided for @creatingMissedTxns.
  ///
  /// In en, this message translates to:
  /// **'Creating missed transactions.'**
  String get creatingMissedTxns;

  /// No description provided for @folderUpper.
  ///
  /// In en, this message translates to:
  /// **'FOLDER'**
  String get folderUpper;

  /// No description provided for @processedUpper.
  ///
  /// In en, this message translates to:
  /// **'PROCESSED'**
  String get processedUpper;

  /// No description provided for @selectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedLabel;

  /// No description provided for @nTransactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String nTransactions(int count);

  /// No description provided for @networkUpper.
  ///
  /// In en, this message translates to:
  /// **'NETWORK'**
  String get networkUpper;

  /// No description provided for @localOnly.
  ///
  /// In en, this message translates to:
  /// **'Local Only'**
  String get localOnly;

  /// No description provided for @transactionHistory.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistory;

  /// No description provided for @errorLoadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Error loading history: {details}'**
  String errorLoadingHistory(String details);

  /// No description provided for @recurringHistoryEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Transactions generated by this automation will appear here.'**
  String get recurringHistoryEmptyDesc;

  /// No description provided for @todayLower.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayLower;

  /// No description provided for @tomorrowLower.
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get tomorrowLower;

  /// No description provided for @betaBadge.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get betaBadge;

  /// No description provided for @noCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get noCategories;

  /// No description provided for @categoriesEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Create categories to organize your expenses'**
  String get categoriesEmptyDesc;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get addCategory;

  /// No description provided for @searchCategoriesHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories and groups...'**
  String get searchCategoriesHint;

  /// No description provided for @addNew.
  ///
  /// In en, this message translates to:
  /// **'Add New'**
  String get addNew;

  /// No description provided for @addCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Classify your transactions for better tracking'**
  String get addCategoryDesc;

  /// No description provided for @addGroup.
  ///
  /// In en, this message translates to:
  /// **'Add Group'**
  String get addGroup;

  /// No description provided for @editGroup.
  ///
  /// In en, this message translates to:
  /// **'Edit Group'**
  String get editGroup;

  /// No description provided for @categoryGroupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Category group'**
  String get categoryGroupSubtitle;

  /// No description provided for @groupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Group name (e.g. Food, Transport)'**
  String get groupNameHint;

  /// No description provided for @deleteGroupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete Group?'**
  String get deleteGroupConfirm;

  /// No description provided for @deleteGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Categories in \"{name}\" will be moved to \"Ungrouped\".'**
  String deleteGroupBody(String name);

  /// No description provided for @categoryDetail.
  ///
  /// In en, this message translates to:
  /// **'Category Detail'**
  String get categoryDetail;

  /// No description provided for @groupUpper.
  ///
  /// In en, this message translates to:
  /// **'GROUP'**
  String get groupUpper;

  /// No description provided for @typeUpper.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get typeUpper;

  /// No description provided for @incomeAndExpense.
  ///
  /// In en, this message translates to:
  /// **'Income & Expense'**
  String get incomeAndExpense;

  /// No description provided for @cannotDeleteCategory.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete category'**
  String get cannotDeleteCategory;

  /// No description provided for @cannotDeleteCategoryBody.
  ///
  /// In en, this message translates to:
  /// **'This category has transactions linked to it. To delete this category, delete the linked transactions first.'**
  String get cannotDeleteCategoryBody;

  /// No description provided for @editCategory.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get editCategory;

  /// No description provided for @newCategory.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategory;

  /// No description provided for @optionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optionalLabel;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @bothLabel.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get bothLabel;

  /// No description provided for @saveCategory.
  ///
  /// In en, this message translates to:
  /// **'Save category'**
  String get saveCategory;

  /// No description provided for @categoryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Category updated'**
  String get categoryUpdated;

  /// No description provided for @categoryAdded.
  ///
  /// In en, this message translates to:
  /// **'Category added'**
  String get categoryAdded;

  /// No description provided for @categoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get categoryNameLabel;

  /// No description provided for @livePreview.
  ///
  /// In en, this message translates to:
  /// **'LIVE PREVIEW'**
  String get livePreview;

  /// No description provided for @selectGroup.
  ///
  /// In en, this message translates to:
  /// **'Select Group'**
  String get selectGroup;

  /// No description provided for @groupNameShortHint.
  ///
  /// In en, this message translates to:
  /// **'Group name...'**
  String get groupNameShortHint;

  /// No description provided for @addNewGroup.
  ///
  /// In en, this message translates to:
  /// **'Add New Group'**
  String get addNewGroup;

  /// No description provided for @noBudgetSet.
  ///
  /// In en, this message translates to:
  /// **'No budget set'**
  String get noBudgetSet;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage\nCategories'**
  String get categoriesTitle;

  /// No description provided for @noCategoryMatches.
  ///
  /// In en, this message translates to:
  /// **'No categories or groups match \"{query}\".'**
  String noCategoryMatches(String query);

  /// No description provided for @deleteCategoryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete category?'**
  String get deleteCategoryConfirm;

  /// No description provided for @deleteCategoryBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be permanently deleted.'**
  String deleteCategoryBody(String name);

  /// No description provided for @categoryNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Groceries, Rent, Salary'**
  String get categoryNameHint;

  /// No description provided for @tagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage\nTags'**
  String get tagsTitle;

  /// No description provided for @tagsHeaderDesc.
  ///
  /// In en, this message translates to:
  /// **'Organize transactions with custom labels.'**
  String get tagsHeaderDesc;

  /// No description provided for @addTag.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get addTag;

  /// No description provided for @noTags.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get noTags;

  /// No description provided for @tagsEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Create hashtags to track specific expenses.'**
  String get tagsEmptyDesc;

  /// No description provided for @disabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabledLabel;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get noTransactions;

  /// No description provided for @newTag.
  ///
  /// In en, this message translates to:
  /// **'New Tag'**
  String get newTag;

  /// No description provided for @updateTag.
  ///
  /// In en, this message translates to:
  /// **'Update Tag'**
  String get updateTag;

  /// No description provided for @createTag.
  ///
  /// In en, this message translates to:
  /// **'Create Tag'**
  String get createTag;

  /// No description provided for @enableLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enableLabel;

  /// No description provided for @disableLabel.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disableLabel;

  /// No description provided for @deleteTagConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete tag?'**
  String get deleteTagConfirm;

  /// No description provided for @deleteTagBody.
  ///
  /// In en, this message translates to:
  /// **'The tag \"#{name}\" will be permanently deleted.'**
  String deleteTagBody(String name);

  /// No description provided for @selectTags.
  ///
  /// In en, this message translates to:
  /// **'Select Tags'**
  String get selectTags;

  /// No description provided for @tagNameHint.
  ///
  /// In en, this message translates to:
  /// **'Example: weekend, trip-to-goa'**
  String get tagNameHint;

  /// No description provided for @searchOrCreateTagHint.
  ///
  /// In en, this message translates to:
  /// **'Search or create tag...'**
  String get searchOrCreateTagHint;

  /// No description provided for @tagDisabledMessage.
  ///
  /// In en, this message translates to:
  /// **'Tag is disabled. Enable it from More → Tags.'**
  String get tagDisabledMessage;

  /// No description provided for @exportHistory.
  ///
  /// In en, this message translates to:
  /// **'Export History'**
  String get exportHistory;

  /// No description provided for @exportAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Export Analytics'**
  String get exportAnalytics;

  /// No description provided for @selectFormat.
  ///
  /// In en, this message translates to:
  /// **'SELECT FORMAT'**
  String get selectFormat;

  /// No description provided for @formatUpper.
  ///
  /// In en, this message translates to:
  /// **'FORMAT'**
  String get formatUpper;

  /// No description provided for @spreadsheetLabel.
  ///
  /// In en, this message translates to:
  /// **'SPREADSHEET'**
  String get spreadsheetLabel;

  /// No description provided for @documentLabel.
  ///
  /// In en, this message translates to:
  /// **'DOCUMENT'**
  String get documentLabel;

  /// No description provided for @pdfDocument.
  ///
  /// In en, this message translates to:
  /// **'PDF Document'**
  String get pdfDocument;

  /// No description provided for @pdfDocumentDesc.
  ///
  /// In en, this message translates to:
  /// **'Universal format for high-fidelity printing.'**
  String get pdfDocumentDesc;

  /// No description provided for @generateReport.
  ///
  /// In en, this message translates to:
  /// **'Generate Report'**
  String get generateReport;

  /// No description provided for @applyCurrentFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply current filters'**
  String get applyCurrentFilters;

  /// No description provided for @applyFiltersDesc.
  ///
  /// In en, this message translates to:
  /// **'Generate report using the active filters from the history page.'**
  String get applyFiltersDesc;

  /// No description provided for @periodAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get periodAllTime;

  /// No description provided for @selectedPeriod.
  ///
  /// In en, this message translates to:
  /// **'SELECTED PERIOD'**
  String get selectedPeriod;

  /// No description provided for @analyticsDateFilterInfo.
  ///
  /// In en, this message translates to:
  /// **'Date filters from your current analytics view are automatically applied to this report.'**
  String get analyticsDateFilterInfo;

  /// No description provided for @exportSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Export Successful'**
  String get exportSuccessful;

  /// No description provided for @reportReady.
  ///
  /// In en, this message translates to:
  /// **'Your report is ready.'**
  String get reportReady;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open File'**
  String get openFile;

  /// No description provided for @savingEllipsis.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get savingEllipsis;

  /// No description provided for @saveToFolder.
  ///
  /// In en, this message translates to:
  /// **'Save to Folder'**
  String get saveToFolder;

  /// No description provided for @shareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareLabel;

  /// No description provided for @noAppToOpen.
  ///
  /// In en, this message translates to:
  /// **'No app found to open this file type.'**
  String get noAppToOpen;

  /// No description provided for @fileSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved successfully.'**
  String get fileSaved;

  /// No description provided for @couldNotShareFile.
  ///
  /// In en, this message translates to:
  /// **'Could not share file: {details}'**
  String couldNotShareFile(String details);

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export Failed'**
  String get exportFailed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @exportGenerateFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to generate file. Please try again.'**
  String get exportGenerateFailed;

  /// No description provided for @failedToSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Failed to save file.'**
  String get failedToSaveFile;

  /// No description provided for @chartsTitle.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get chartsTitle;

  /// No description provided for @chartsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visualise your spending patterns over time.'**
  String get chartsSubtitle;

  /// No description provided for @wipBadge.
  ///
  /// In en, this message translates to:
  /// **'WIP'**
  String get wipBadge;

  /// No description provided for @failedToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get failedToLoadData;

  /// No description provided for @noDataForPeriod.
  ///
  /// In en, this message translates to:
  /// **'No data for this period'**
  String get noDataForPeriod;

  /// No description provided for @tapBarForDetails.
  ///
  /// In en, this message translates to:
  /// **'Tap a bar to see details'**
  String get tapBarForDetails;

  /// No description provided for @incomeUpper.
  ///
  /// In en, this message translates to:
  /// **'INCOME'**
  String get incomeUpper;

  /// No description provided for @expenseUpper.
  ///
  /// In en, this message translates to:
  /// **'EXPENSE'**
  String get expenseUpper;

  /// No description provided for @netUpper.
  ///
  /// In en, this message translates to:
  /// **'NET'**
  String get netUpper;

  /// No description provided for @noExpenseBreakdown.
  ///
  /// In en, this message translates to:
  /// **'No expense breakdown available.'**
  String get noExpenseBreakdown;

  /// No description provided for @byCategoryUpper.
  ///
  /// In en, this message translates to:
  /// **'BY CATEGORY'**
  String get byCategoryUpper;

  /// No description provided for @faqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faqTitle;

  /// No description provided for @faqAddTxnQ.
  ///
  /// In en, this message translates to:
  /// **'How do I add a transaction?'**
  String get faqAddTxnQ;

  /// No description provided for @faqAddTxnA.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button on the bottom right to add a new transaction. Fill in the amount, select a category and account, then save.'**
  String get faqAddTxnA;

  /// No description provided for @faqAccountsQ.
  ///
  /// In en, this message translates to:
  /// **'How do I manage accounts?'**
  String get faqAccountsQ;

  /// No description provided for @faqAccountsA.
  ///
  /// In en, this message translates to:
  /// **'Go to More → Accounts to see all your wallets and bank accounts. You can add new accounts or edit existing ones from there.'**
  String get faqAccountsA;

  /// No description provided for @faqTransfersQ.
  ///
  /// In en, this message translates to:
  /// **'How do transfers work?'**
  String get faqTransfersQ;

  /// No description provided for @faqTransfersA.
  ///
  /// In en, this message translates to:
  /// **'When adding a transaction, select \"Transfer\" as the type. Pick the source and destination accounts and the amount will be moved between them.'**
  String get faqTransfersA;

  /// No description provided for @faqCategoriesQ.
  ///
  /// In en, this message translates to:
  /// **'Can I customize categories?'**
  String get faqCategoriesQ;

  /// No description provided for @faqCategoriesA.
  ///
  /// In en, this message translates to:
  /// **'Yes! Go to More → Categories to view all categories. Default categories cannot be deleted, but you can add your own custom categories.'**
  String get faqCategoriesA;

  /// No description provided for @dataExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get dataExportTitle;

  /// No description provided for @backupUpper.
  ///
  /// In en, this message translates to:
  /// **'BACKUP'**
  String get backupUpper;

  /// No description provided for @exportCsvDesc.
  ///
  /// In en, this message translates to:
  /// **'Exports transactions, categories, accounts and tags. Does not include recurring automations, budgets, loans, investments, or attachments.'**
  String get exportCsvDesc;

  /// No description provided for @exportJsonDesc.
  ///
  /// In en, this message translates to:
  /// **'Complete app backup (excluding attachments). Can be used to restore all your data on a new device or after reinstalling.'**
  String get exportJsonDesc;

  /// No description provided for @fileReady.
  ///
  /// In en, this message translates to:
  /// **'Your file is ready.'**
  String get fileReady;

  /// No description provided for @saveACopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get saveACopy;

  /// No description provided for @dataImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get dataImportTitle;

  /// No description provided for @selectFileImport.
  ///
  /// In en, this message translates to:
  /// **'Select File & Import'**
  String get selectFileImport;

  /// No description provided for @overrideExistingData.
  ///
  /// In en, this message translates to:
  /// **'Override existing data'**
  String get overrideExistingData;

  /// No description provided for @importWipeDesc.
  ///
  /// In en, this message translates to:
  /// **'All existing data will be wiped before import.'**
  String get importWipeDesc;

  /// No description provided for @importMergeDesc.
  ///
  /// In en, this message translates to:
  /// **'New records will be merged with existing data.'**
  String get importMergeDesc;

  /// No description provided for @importWipeWarning.
  ///
  /// In en, this message translates to:
  /// **'All existing data will be permanently deleted before import.'**
  String get importWipeWarning;

  /// No description provided for @importMergeChip.
  ///
  /// In en, this message translates to:
  /// **'New records will be merged with your existing data.'**
  String get importMergeChip;

  /// No description provided for @importReplaceWarning.
  ///
  /// In en, this message translates to:
  /// **'All existing data will be permanently deleted and replaced with the backup.'**
  String get importReplaceWarning;

  /// No description provided for @downloadTemplate.
  ///
  /// In en, this message translates to:
  /// **'Download Template'**
  String get downloadTemplate;

  /// No description provided for @downloadTemplateDesc.
  ///
  /// In en, this message translates to:
  /// **'Get a CSV with the correct column headers to format your data.'**
  String get downloadTemplateDesc;

  /// No description provided for @backupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic\nBackups'**
  String get backupsTitle;

  /// No description provided for @backupsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep a fresh copy of your data saved to your device, on a schedule.'**
  String get backupsSubtitle;

  /// No description provided for @statusSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusSectionLabel;

  /// No description provided for @configurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get configurationLabel;

  /// No description provided for @actionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actionsLabel;

  /// No description provided for @backupNow.
  ///
  /// In en, this message translates to:
  /// **'Backup now'**
  String get backupNow;

  /// No description provided for @alreadyBackedUpToday.
  ///
  /// In en, this message translates to:
  /// **'Already backed up today'**
  String get alreadyBackedUpToday;

  /// No description provided for @lastBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Last backup failed'**
  String get lastBackupFailed;

  /// No description provided for @backupFolderErrorDesc.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t access your backup folder. It may have moved or permission may have been revoked.'**
  String get backupFolderErrorDesc;

  /// No description provided for @attemptedOn.
  ///
  /// In en, this message translates to:
  /// **'Attempted {label}'**
  String attemptedOn(String label);

  /// No description provided for @chooseNewFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose new folder'**
  String get chooseNewFolder;

  /// No description provided for @backedUp.
  ///
  /// In en, this message translates to:
  /// **'Backed up'**
  String get backedUp;

  /// No description provided for @backedUpOn.
  ///
  /// In en, this message translates to:
  /// **'Backed up {label}'**
  String backedUpOn(String label);

  /// No description provided for @lastCopySaved.
  ///
  /// In en, this message translates to:
  /// **'Last copy saved successfully. Keeping your most recent {count} backups.'**
  String lastCopySaved(String count);

  /// No description provided for @neverLoseData.
  ///
  /// In en, this message translates to:
  /// **'Never lose your data'**
  String get neverLoseData;

  /// No description provided for @neverLoseDataDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic backups and Kuber will save a copy to a folder you choose when an app open is due.'**
  String get neverLoseDataDesc;

  /// No description provided for @automaticBackups.
  ///
  /// In en, this message translates to:
  /// **'Automatic Backups'**
  String get automaticBackups;

  /// No description provided for @saveCopyOnSchedule.
  ///
  /// In en, this message translates to:
  /// **'Save a copy on a schedule'**
  String get saveCopyOnSchedule;

  /// No description provided for @keepLast.
  ///
  /// In en, this message translates to:
  /// **'Keep last'**
  String get keepLast;

  /// No description provided for @backupFolder.
  ///
  /// In en, this message translates to:
  /// **'Backup folder'**
  String get backupFolder;

  /// No description provided for @exportingData.
  ///
  /// In en, this message translates to:
  /// **'Exporting data...'**
  String get exportingData;

  /// No description provided for @preparingFile.
  ///
  /// In en, this message translates to:
  /// **'Preparing your file'**
  String get preparingFile;

  /// No description provided for @dataExportedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Data exported successfully'**
  String get dataExportedSuccess;

  /// No description provided for @exportComplete.
  ///
  /// In en, this message translates to:
  /// **'Export Complete'**
  String get exportComplete;

  /// No description provided for @savedToDownloads.
  ///
  /// In en, this message translates to:
  /// **'Saved to Downloads/{fileName}'**
  String savedToDownloads(String fileName);

  /// No description provided for @exportFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailedMsg(String error);

  /// No description provided for @downloadingTemplate.
  ///
  /// In en, this message translates to:
  /// **'Downloading template...'**
  String get downloadingTemplate;

  /// No description provided for @preparingCsvTemplate.
  ///
  /// In en, this message translates to:
  /// **'Preparing CSV template'**
  String get preparingCsvTemplate;

  /// No description provided for @templateDownloadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Template downloaded successfully'**
  String get templateDownloadedSuccess;

  /// No description provided for @downloadComplete.
  ///
  /// In en, this message translates to:
  /// **'Download Complete'**
  String get downloadComplete;

  /// No description provided for @downloadFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Download failed: {error}'**
  String downloadFailedMsg(String error);

  /// No description provided for @downloadFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Failed'**
  String get downloadFailedTitle;

  /// No description provided for @importFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Import failed: {error}'**
  String importFailedMsg(String error);

  /// No description provided for @mockDataGenerated.
  ///
  /// In en, this message translates to:
  /// **'Mock data generated successfully'**
  String get mockDataGenerated;

  /// No description provided for @generationFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Generation failed: {error}'**
  String generationFailedMsg(String error);

  /// No description provided for @allDataCleared.
  ///
  /// In en, this message translates to:
  /// **'All data cleared successfully'**
  String get allDataCleared;

  /// No description provided for @clearFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Clear failed: {error}'**
  String clearFailedMsg(String error);

  /// No description provided for @rebuildFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Rebuild failed: {error}'**
  String rebuildFailedMsg(String error);

  /// No description provided for @notifNewRecurring.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{New recurring transaction} other{{count} recurring transactions added}}'**
  String notifNewRecurring(int count);

  /// No description provided for @notifRecurringBody.
  ///
  /// In en, this message translates to:
  /// **'{name} - added while you were away'**
  String notifRecurringBody(String name);

  /// No description provided for @notifLoanEmiTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan EMI deducted'**
  String get notifLoanEmiTitle;

  /// No description provided for @notifLoanEmiBody.
  ///
  /// In en, this message translates to:
  /// **'{name} - EMI added to your transactions'**
  String notifLoanEmiBody(String name);

  /// No description provided for @notifInvestmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Investment contribution added'**
  String get notifInvestmentTitle;

  /// No description provided for @notifInvestmentBody.
  ///
  /// In en, this message translates to:
  /// **'{name} - SIP contribution recorded'**
  String notifInvestmentBody(String name);

  /// No description provided for @notifMoneyToCollect.
  ///
  /// In en, this message translates to:
  /// **'Money to collect'**
  String get notifMoneyToCollect;

  /// No description provided for @notifMoneyToRepay.
  ///
  /// In en, this message translates to:
  /// **'Money to repay'**
  String get notifMoneyToRepay;

  /// No description provided for @notifLedgerReminderBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{{person} - due today} =1{{person} - 1 day overdue} other{{person} - {count} days overdue}}'**
  String notifLedgerReminderBody(String person, int count);

  /// No description provided for @notifBudgetAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget Alert'**
  String get notifBudgetAlertTitle;

  /// No description provided for @notifBudgetReachedBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached {pct}% of your {category} budget'**
  String notifBudgetReachedBody(String pct, String category);

  /// No description provided for @notifBudgetSpentBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve spent {amount} in {category} category'**
  String notifBudgetSpentBody(String amount, String category);

  /// No description provided for @wgtBalanceHeroName.
  ///
  /// In en, this message translates to:
  /// **'Balance Card'**
  String get wgtBalanceHeroName;

  /// No description provided for @wgtBalanceHeroDesc.
  ///
  /// In en, this message translates to:
  /// **'Current-month net with income / expense split'**
  String get wgtBalanceHeroDesc;

  /// No description provided for @wgtInsightStoriesName.
  ///
  /// In en, this message translates to:
  /// **'Money Stories'**
  String get wgtInsightStoriesName;

  /// No description provided for @wgtInsightStoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Recaps and highlights about your money'**
  String get wgtInsightStoriesDesc;

  /// No description provided for @wgtQuickAddName.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get wgtQuickAddName;

  /// No description provided for @wgtQuickAddDesc.
  ///
  /// In en, this message translates to:
  /// **'One-tap expense / income / transfer entry'**
  String get wgtQuickAddDesc;

  /// No description provided for @wgtSpendingStatsName.
  ///
  /// In en, this message translates to:
  /// **'Spending Stats'**
  String get wgtSpendingStatsName;

  /// No description provided for @wgtSpendingStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Spent vs received this month'**
  String get wgtSpendingStatsDesc;

  /// No description provided for @wgtHomeAccountsName.
  ///
  /// In en, this message translates to:
  /// **'Bank Accounts'**
  String get wgtHomeAccountsName;

  /// No description provided for @wgtHomeAccountsDesc.
  ///
  /// In en, this message translates to:
  /// **'All accounts and balances'**
  String get wgtHomeAccountsDesc;

  /// No description provided for @wgtSevenDayChartName.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days Chart'**
  String get wgtSevenDayChartName;

  /// No description provided for @wgtSevenDayChartDesc.
  ///
  /// In en, this message translates to:
  /// **'Daily income vs expense for the past week'**
  String get wgtSevenDayChartDesc;

  /// No description provided for @wgtBudgetSnapshotName.
  ///
  /// In en, this message translates to:
  /// **'Budget Snapshot'**
  String get wgtBudgetSnapshotName;

  /// No description provided for @wgtBudgetSnapshotDesc.
  ///
  /// In en, this message translates to:
  /// **'Progress against active budgets'**
  String get wgtBudgetSnapshotDesc;

  /// No description provided for @wgtUpcomingRecurringName.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Recurring'**
  String get wgtUpcomingRecurringName;

  /// No description provided for @wgtUpcomingRecurringDesc.
  ///
  /// In en, this message translates to:
  /// **'Next recurring transactions due'**
  String get wgtUpcomingRecurringDesc;

  /// No description provided for @wgtRecentTransactionsName.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get wgtRecentTransactionsName;

  /// No description provided for @wgtRecentTransactionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Latest activity at a glance'**
  String get wgtRecentTransactionsDesc;

  /// No description provided for @wgtSummaryCardName.
  ///
  /// In en, this message translates to:
  /// **'Summary Card'**
  String get wgtSummaryCardName;

  /// No description provided for @wgtSummaryCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Income, expense and net for the period'**
  String get wgtSummaryCardDesc;

  /// No description provided for @wgtSpendingTrendName.
  ///
  /// In en, this message translates to:
  /// **'Spending Trend'**
  String get wgtSpendingTrendName;

  /// No description provided for @wgtSpendingTrendDesc.
  ///
  /// In en, this message translates to:
  /// **'Bar / line chart with bucket dropdown'**
  String get wgtSpendingTrendDesc;

  /// No description provided for @wgtWeeklyHeatmapName.
  ///
  /// In en, this message translates to:
  /// **'Weekly Heatmap'**
  String get wgtWeeklyHeatmapName;

  /// No description provided for @wgtWeeklyHeatmapDesc.
  ///
  /// In en, this message translates to:
  /// **'Average expense by day of week'**
  String get wgtWeeklyHeatmapDesc;

  /// No description provided for @wgtSizeDistributionName.
  ///
  /// In en, this message translates to:
  /// **'Transaction Sizes'**
  String get wgtSizeDistributionName;

  /// No description provided for @wgtSizeDistributionDesc.
  ///
  /// In en, this message translates to:
  /// **'Small / medium / large breakdown'**
  String get wgtSizeDistributionDesc;

  /// No description provided for @wgtCategoryBreakdownName.
  ///
  /// In en, this message translates to:
  /// **'Category Breakdown'**
  String get wgtCategoryBreakdownName;

  /// No description provided for @wgtCategoryBreakdownDesc.
  ///
  /// In en, this message translates to:
  /// **'Spending grouped by category'**
  String get wgtCategoryBreakdownDesc;

  /// No description provided for @wgtTagAnalyticsName.
  ///
  /// In en, this message translates to:
  /// **'Tag Analytics'**
  String get wgtTagAnalyticsName;

  /// No description provided for @wgtTagAnalyticsDesc.
  ///
  /// In en, this message translates to:
  /// **'Totals grouped by tag'**
  String get wgtTagAnalyticsDesc;

  /// No description provided for @wgtBiggestTransactionsName.
  ///
  /// In en, this message translates to:
  /// **'Biggest Transactions'**
  String get wgtBiggestTransactionsName;

  /// No description provided for @wgtBiggestTransactionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Top 5 by amount, expense or income'**
  String get wgtBiggestTransactionsDesc;

  /// No description provided for @atLeastOneWidget.
  ///
  /// In en, this message translates to:
  /// **'At least one widget must be enabled'**
  String get atLeastOneWidget;

  /// No description provided for @discardChangesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesConfirm;

  /// No description provided for @discardChangesBody.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes to your widgets. Leaving now will discard them.'**
  String get discardChangesBody;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @discardLabel.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardLabel;

  /// No description provided for @unlockToContinue.
  ///
  /// In en, this message translates to:
  /// **'Unlock to continue'**
  String get unlockToContinue;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Your personal money diary'**
  String get splashTagline;

  /// No description provided for @tutCh0Title.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get tutCh0Title;

  /// No description provided for @tutCh0Desc.
  ///
  /// In en, this message translates to:
  /// **'Add income, expenses, transfers, notes, receipts and tags.'**
  String get tutCh0Desc;

  /// No description provided for @tutCh0St0Title.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get tutCh0St0Title;

  /// No description provided for @tutCh0St0Desc.
  ///
  /// In en, this message translates to:
  /// **'Type the amount directly. Tap the calculator icon to open the built-in expression calculator.'**
  String get tutCh0St0Desc;

  /// No description provided for @tutCh0St1Title.
  ///
  /// In en, this message translates to:
  /// **'Transaction type'**
  String get tutCh0St1Title;

  /// No description provided for @tutCh0St1Desc.
  ///
  /// In en, this message translates to:
  /// **'Choose Income, Expense, or Transfer between your accounts.'**
  String get tutCh0St1Desc;

  /// No description provided for @tutCh0St2Title.
  ///
  /// In en, this message translates to:
  /// **'Pick a category'**
  String get tutCh0St2Title;

  /// No description provided for @tutCh0St2Desc.
  ///
  /// In en, this message translates to:
  /// **'Categories organize your spending. Tap to choose an existing one or create your own.'**
  String get tutCh0St2Desc;

  /// No description provided for @tutCh0St3Title.
  ///
  /// In en, this message translates to:
  /// **'Pick an account'**
  String get tutCh0St3Title;

  /// No description provided for @tutCh0St3Desc.
  ///
  /// In en, this message translates to:
  /// **'Choose which wallet or bank account this belongs to.'**
  String get tutCh0St3Desc;

  /// No description provided for @tutCh0St4Title.
  ///
  /// In en, this message translates to:
  /// **'Name it'**
  String get tutCh0St4Title;

  /// No description provided for @tutCh0St4Desc.
  ///
  /// In en, this message translates to:
  /// **'Start typing and Kuber will suggest from your past transactions automatically.'**
  String get tutCh0St4Desc;

  /// No description provided for @tutCh0St5Title.
  ///
  /// In en, this message translates to:
  /// **'Smart suggestions'**
  String get tutCh0St5Title;

  /// No description provided for @tutCh0St5Desc.
  ///
  /// In en, this message translates to:
  /// **'Tap a suggestion to auto-fill the name, category, and account in one tap.'**
  String get tutCh0St5Desc;

  /// No description provided for @tutCh0St6Title.
  ///
  /// In en, this message translates to:
  /// **'Notes & attachments'**
  String get tutCh0St6Title;

  /// No description provided for @tutCh0St6Desc.
  ///
  /// In en, this message translates to:
  /// **'Add context or attach a photo of your receipt.'**
  String get tutCh0St6Desc;

  /// No description provided for @tutCh0St7Title.
  ///
  /// In en, this message translates to:
  /// **'Add tags'**
  String get tutCh0St7Title;

  /// No description provided for @tutCh0St7Desc.
  ///
  /// In en, this message translates to:
  /// **'Tags are custom labels that group transactions across categories.'**
  String get tutCh0St7Desc;

  /// No description provided for @tutCh1Title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tutCh1Title;

  /// No description provided for @tutCh1Desc.
  ///
  /// In en, this message translates to:
  /// **'Read your monthly snapshot and use quick actions.'**
  String get tutCh1Desc;

  /// No description provided for @tutCh1St0Title.
  ///
  /// In en, this message translates to:
  /// **'Your monthly snapshot'**
  String get tutCh1St0Title;

  /// No description provided for @tutCh1St0Desc.
  ///
  /// In en, this message translates to:
  /// **'Net flow for this month at a glance. Green is income, red is expense. Tap to drill down.'**
  String get tutCh1St0Desc;

  /// No description provided for @tutCh1St1Title.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode'**
  String get tutCh1St1Title;

  /// No description provided for @tutCh1St1Desc.
  ///
  /// In en, this message translates to:
  /// **'Tap the eye icon to instantly hide every balance. Perfect for public places.'**
  String get tutCh1St1Desc;

  /// No description provided for @tutCh1St2Title.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get tutCh1St2Title;

  /// No description provided for @tutCh1St2Desc.
  ///
  /// In en, this message translates to:
  /// **'Log a transaction in seconds without opening the full form. Just type and go.'**
  String get tutCh1St2Desc;

  /// No description provided for @tutCh1St3Title.
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get tutCh1St3Title;

  /// No description provided for @tutCh1St3Desc.
  ///
  /// In en, this message translates to:
  /// **'Your last few transactions appear below the balance card. Tap any to view or edit.'**
  String get tutCh1St3Desc;

  /// No description provided for @tutCh1St4Title.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get tutCh1St4Title;

  /// No description provided for @tutCh1St4Desc.
  ///
  /// In en, this message translates to:
  /// **'Use the bottom bar to switch between Home, History, Analytics, and More.'**
  String get tutCh1St4Desc;

  /// No description provided for @tutCh2Title.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tutCh2Title;

  /// No description provided for @tutCh2Desc.
  ///
  /// In en, this message translates to:
  /// **'Find, filter, inspect and edit past transactions.'**
  String get tutCh2Desc;

  /// No description provided for @tutCh2St0Title.
  ///
  /// In en, this message translates to:
  /// **'Transaction timeline'**
  String get tutCh2St0Title;

  /// No description provided for @tutCh2St0Desc.
  ///
  /// In en, this message translates to:
  /// **'All your transactions, grouped by date. Most recent at the top.'**
  String get tutCh2St0Desc;

  /// No description provided for @tutCh2St1Title.
  ///
  /// In en, this message translates to:
  /// **'Quick filters'**
  String get tutCh2St1Title;

  /// No description provided for @tutCh2St1Desc.
  ///
  /// In en, this message translates to:
  /// **'Filter by Income, Expense, or Transfer instantly using these chips.'**
  String get tutCh2St1Desc;

  /// No description provided for @tutCh2St2Title.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get tutCh2St2Title;

  /// No description provided for @tutCh2St2Desc.
  ///
  /// In en, this message translates to:
  /// **'Tap the filter icon to search by date range, account, category, or tags simultaneously.'**
  String get tutCh2St2Desc;

  /// No description provided for @tutCh2St3Title.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit'**
  String get tutCh2St3Title;

  /// No description provided for @tutCh2St3Desc.
  ///
  /// In en, this message translates to:
  /// **'Tap any transaction to view full details, edit fields, or delete it.'**
  String get tutCh2St3Desc;

  /// No description provided for @tutCh3Title.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get tutCh3Title;

  /// No description provided for @tutCh3Desc.
  ///
  /// In en, this message translates to:
  /// **'Spot trends and understand where your money goes.'**
  String get tutCh3Desc;

  /// No description provided for @tutCh3St0Title.
  ///
  /// In en, this message translates to:
  /// **'Set the date range first'**
  String get tutCh3St0Title;

  /// No description provided for @tutCh3St0Desc.
  ///
  /// In en, this message translates to:
  /// **'By default only today\'s data is shown. Tap this pill and pick \"All time\" so the charts below have something to graph.'**
  String get tutCh3St0Desc;

  /// No description provided for @tutCh3St1Title.
  ///
  /// In en, this message translates to:
  /// **'Your financial snapshot'**
  String get tutCh3St1Title;

  /// No description provided for @tutCh3St1Desc.
  ///
  /// In en, this message translates to:
  /// **'Visual breakdowns of where your money goes each month.'**
  String get tutCh3St1Desc;

  /// No description provided for @tutCh3St2Title.
  ///
  /// In en, this message translates to:
  /// **'Spending trends'**
  String get tutCh3St2Title;

  /// No description provided for @tutCh3St2Desc.
  ///
  /// In en, this message translates to:
  /// **'A bar chart showing daily spending. Switch between 7-day and custom time ranges.'**
  String get tutCh3St2Desc;

  /// No description provided for @tutCh3St3Title.
  ///
  /// In en, this message translates to:
  /// **'Category breakdown'**
  String get tutCh3St3Title;

  /// No description provided for @tutCh3St3Desc.
  ///
  /// In en, this message translates to:
  /// **'See which categories consume the most of your budget at a glance.'**
  String get tutCh3St3Desc;

  /// No description provided for @tutCh3St4Title.
  ///
  /// In en, this message translates to:
  /// **'Filters carry over'**
  String get tutCh3St4Title;

  /// No description provided for @tutCh3St4Desc.
  ///
  /// In en, this message translates to:
  /// **'Any filters you set on the History page also update your analytics view.'**
  String get tutCh3St4Desc;

  /// No description provided for @tutCh4Title.
  ///
  /// In en, this message translates to:
  /// **'More & Settings'**
  String get tutCh4Title;

  /// No description provided for @tutCh4Desc.
  ///
  /// In en, this message translates to:
  /// **'Customize Kuber, manage data and explore deeper tools.'**
  String get tutCh4Desc;

  /// No description provided for @tutCh4St0Title.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get tutCh4St0Title;

  /// No description provided for @tutCh4St0Desc.
  ///
  /// In en, this message translates to:
  /// **'Set monthly spending limits per category. Kuber tracks your progress automatically.'**
  String get tutCh4St0Desc;

  /// No description provided for @tutCh4St1Title.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get tutCh4St1Title;

  /// No description provided for @tutCh4St1Desc.
  ///
  /// In en, this message translates to:
  /// **'Your on-device AI assistant. Ask questions about your spending privately.'**
  String get tutCh4St1Desc;

  /// No description provided for @tutCh4St2Title.
  ///
  /// In en, this message translates to:
  /// **'Settings and your data'**
  String get tutCh4St2Title;

  /// No description provided for @tutCh4St2Desc.
  ///
  /// In en, this message translates to:
  /// **'Find export, import and backups in Settings. Everything stays on your device.'**
  String get tutCh4St2Desc;

  /// No description provided for @tutorialUpper.
  ///
  /// In en, this message translates to:
  /// **'TUTORIAL'**
  String get tutorialUpper;

  /// No description provided for @pickChapter.
  ///
  /// In en, this message translates to:
  /// **'Pick a chapter.'**
  String get pickChapter;

  /// No description provided for @pickChapterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Five quick chapters, about 2 minutes each. Jump in anywhere.'**
  String get pickChapterSubtitle;

  /// No description provided for @startFromBeginning.
  ///
  /// In en, this message translates to:
  /// **'Start from beginning →'**
  String get startFromBeginning;

  /// No description provided for @skipTutorialConfirm.
  ///
  /// In en, this message translates to:
  /// **'Skip tutorial?'**
  String get skipTutorialConfirm;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @skipLabel.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipLabel;

  /// No description provided for @replayHint.
  ///
  /// In en, this message translates to:
  /// **'You can always replay it from Settings → Tutorial.'**
  String get replayHint;

  /// No description provided for @replayHintApp.
  ///
  /// In en, this message translates to:
  /// **'You can always replay it from Settings → App Tutorial.'**
  String get replayHintApp;

  /// No description provided for @tutStepsAndMin.
  ///
  /// In en, this message translates to:
  /// **'{count} steps · ~{mins} min'**
  String tutStepsAndMin(String count, String mins);

  /// No description provided for @chapterDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter {num} done! 🎉'**
  String chapterDoneTitle(String num);

  /// No description provided for @endTutorial.
  ///
  /// In en, this message translates to:
  /// **'End tutorial'**
  String get endTutorial;

  /// No description provided for @readyToStart.
  ///
  /// In en, this message translates to:
  /// **'Ready to start \"{title}\"?'**
  String readyToStart(String title);

  /// No description provided for @exitTutorialConfirm.
  ///
  /// In en, this message translates to:
  /// **'Exit tutorial?'**
  String get exitTutorialConfirm;

  /// No description provided for @exitLabel.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitLabel;

  /// No description provided for @chapterXofY.
  ///
  /// In en, this message translates to:
  /// **'Chapter {current} of {total}'**
  String chapterXofY(String current, String total);

  /// No description provided for @skipTour.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get skipTour;

  /// No description provided for @nextArrow.
  ///
  /// In en, this message translates to:
  /// **'Next ›'**
  String get nextArrow;

  /// No description provided for @incShort.
  ///
  /// In en, this message translates to:
  /// **'INC'**
  String get incShort;

  /// No description provided for @expShort.
  ///
  /// In en, this message translates to:
  /// **'EXP'**
  String get expShort;

  /// No description provided for @disbursedOn.
  ///
  /// In en, this message translates to:
  /// **'Disbursed on'**
  String get disbursedOn;

  /// No description provided for @emiDebitedFrom.
  ///
  /// In en, this message translates to:
  /// **'EMI debited from'**
  String get emiDebitedFrom;

  /// No description provided for @searchAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Search accounts...'**
  String get searchAccountsHint;

  /// No description provided for @noAccountsMatch.
  ///
  /// In en, this message translates to:
  /// **'No accounts match \'{query}\''**
  String noAccountsMatch(String query);

  /// No description provided for @monthlyNetAutomation.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY NET'**
  String get monthlyNetAutomation;

  /// No description provided for @disableAccount.
  ///
  /// In en, this message translates to:
  /// **'Disable account'**
  String get disableAccount;

  /// No description provided for @enableAccount.
  ///
  /// In en, this message translates to:
  /// **'Enable account'**
  String get enableAccount;

  /// No description provided for @accountHidden.
  ///
  /// In en, this message translates to:
  /// **'Account hidden'**
  String get accountHidden;

  /// No description provided for @accountRestored.
  ///
  /// In en, this message translates to:
  /// **'Account restored'**
  String get accountRestored;

  /// No description provided for @disableAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'This account will be hidden from pickers and home cards. You can re-enable it anytime.'**
  String get disableAccountConfirm;

  /// No description provided for @hiddenChip.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hiddenChip;

  /// No description provided for @shareStory.
  ///
  /// In en, this message translates to:
  /// **'Share story'**
  String get shareStory;

  /// No description provided for @shareAsImage.
  ///
  /// In en, this message translates to:
  /// **'Share as image'**
  String get shareAsImage;

  /// No description provided for @shareAsText.
  ///
  /// In en, this message translates to:
  /// **'Share as text'**
  String get shareAsText;

  /// No description provided for @confirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmLabel;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @sourceSms.
  ///
  /// In en, this message translates to:
  /// **'SMS import'**
  String get sourceSms;

  /// No description provided for @sourceRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get sourceRecurring;

  /// No description provided for @sourceLentBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Lent or Borrowed'**
  String get sourceLentBorrowed;

  /// No description provided for @sourceLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get sourceLoan;

  /// No description provided for @sourceInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment / SIP'**
  String get sourceInvestment;

  /// No description provided for @sourceQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get sourceQuickAdd;

  /// No description provided for @sourceManual.
  ///
  /// In en, this message translates to:
  /// **'Entered by you'**
  String get sourceManual;

  /// No description provided for @sourceBalanceAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Balance adjustment'**
  String get sourceBalanceAdjustment;

  /// No description provided for @viewOriginalSms.
  ///
  /// In en, this message translates to:
  /// **'View original SMS'**
  String get viewOriginalSms;

  /// No description provided for @accountTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get accountTypeLabel;

  /// No description provided for @accountNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumberLabel;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @lastTransactionLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Transaction'**
  String get lastTransactionLabel;

  /// No description provided for @budgetStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget Status'**
  String get budgetStatusLabel;

  /// No description provided for @setBudgetForCategory.
  ///
  /// In en, this message translates to:
  /// **'Set a budget for this category'**
  String get setBudgetForCategory;

  /// No description provided for @usageCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Usage Count'**
  String get usageCountLabel;

  /// No description provided for @firstUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'First Used'**
  String get firstUsedLabel;

  /// No description provided for @lastUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Used'**
  String get lastUsedLabel;

  /// No description provided for @viewTaggedTransactions.
  ///
  /// In en, this message translates to:
  /// **'View Tagged Transactions'**
  String get viewTaggedTransactions;

  /// No description provided for @accountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// No description provided for @dateTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get dateTimeTitle;

  /// No description provided for @originalSmsLabel.
  ///
  /// In en, this message translates to:
  /// **'Original SMS'**
  String get originalSmsLabel;

  /// No description provided for @transactionsCountValue.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions'**
  String transactionsCountValue(int count);

  /// No description provided for @editAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update account details'**
  String get editAccountSubtitle;

  /// No description provided for @accountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get accountNameLabel;

  /// No description provided for @accountNameHint.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountNameHint;

  /// No description provided for @accountTypeBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get accountTypeBank;

  /// No description provided for @accountTypeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get accountTypeCash;

  /// No description provided for @accountTypeCreditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get accountTypeCreditCard;

  /// No description provided for @accountTypeLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account type is fixed'**
  String get accountTypeLockedTitle;

  /// No description provided for @accountTypeLockedBody.
  ///
  /// In en, this message translates to:
  /// **'Account type cannot be changed after creation. To use a different type, create a new account.'**
  String get accountTypeLockedBody;

  /// No description provided for @accountTypeLockedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Why is this locked?'**
  String get accountTypeLockedTooltip;

  /// No description provided for @accountIdentifierLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Number / Identifier'**
  String get accountIdentifierLabel;

  /// No description provided for @accountIdentifierHint.
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits or full number'**
  String get accountIdentifierHint;

  /// No description provided for @accountIdentifierHelper.
  ///
  /// In en, this message translates to:
  /// **'Last 4 digits or full number. Used to match SMS imports.'**
  String get accountIdentifierHelper;

  /// No description provided for @makeDefaultAccount.
  ///
  /// In en, this message translates to:
  /// **'Make this the default account'**
  String get makeDefaultAccount;

  /// No description provided for @makeDefaultAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Pre-selected when adding transactions via Quick Add, Voice Add or Ask Kuber.'**
  String get makeDefaultAccountSub;

  /// No description provided for @currentBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get currentBalanceLabel;

  /// No description provided for @limitSpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Limit Spent'**
  String get limitSpentLabel;

  /// No description provided for @totalLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Limit'**
  String get totalLimitLabel;

  /// No description provided for @totalLimitHelper.
  ///
  /// In en, this message translates to:
  /// **'The card\'s overall credit limit. Editing this won\'t create an adjustment.'**
  String get totalLimitHelper;

  /// No description provided for @balanceAdjustHelper.
  ///
  /// In en, this message translates to:
  /// **'Changing this will create a balance adjustment transaction for the difference.'**
  String get balanceAdjustHelper;

  /// No description provided for @adjustmentWillBeCredited.
  ///
  /// In en, this message translates to:
  /// **'A balance adjustment of {amount} will be credited.'**
  String adjustmentWillBeCredited(String amount);

  /// No description provided for @adjustmentWillBeDebited.
  ///
  /// In en, this message translates to:
  /// **'A balance adjustment of {amount} will be debited.'**
  String adjustmentWillBeDebited(String amount);

  /// No description provided for @disableAccountToggle.
  ///
  /// In en, this message translates to:
  /// **'Disable Account'**
  String get disableAccountToggle;

  /// No description provided for @disableAccountHelper.
  ///
  /// In en, this message translates to:
  /// **'Hidden from pickers and home cards. Existing transactions remain.'**
  String get disableAccountHelper;

  /// No description provided for @accountDisabledToggle.
  ///
  /// In en, this message translates to:
  /// **'Account disabled'**
  String get accountDisabledToggle;

  /// No description provided for @accountDisabledHelper.
  ///
  /// In en, this message translates to:
  /// **'This account is hidden. Turn off to show it again.'**
  String get accountDisabledHelper;

  /// No description provided for @accountUpdated.
  ///
  /// In en, this message translates to:
  /// **'Account updated'**
  String get accountUpdated;

  /// No description provided for @couldntLoadBalance.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load balance'**
  String get couldntLoadBalance;

  /// No description provided for @pickNewDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a new default account'**
  String get pickNewDefaultTitle;

  /// No description provided for @pickNewDefaultBody.
  ///
  /// In en, this message translates to:
  /// **'This is your default account. Choose a replacement before deleting it.'**
  String get pickNewDefaultBody;

  /// No description provided for @adjustmentModalTitle.
  ///
  /// In en, this message translates to:
  /// **'Create adjustment transaction?'**
  String get adjustmentModalTitle;

  /// No description provided for @adjustmentModalBody.
  ///
  /// In en, this message translates to:
  /// **'The {noun} is changing from {from} to {to}. A balance adjustment transaction for {diff} will be created.'**
  String adjustmentModalBody(String noun, String from, String to, String diff);

  /// No description provided for @adjustmentModalChip.
  ///
  /// In en, this message translates to:
  /// **'{nounCap} {direction} {diff}. This won\'t count as income or expense.'**
  String adjustmentModalChip(String nounCap, String direction, String diff);

  /// No description provided for @adjustmentCreateAndSave.
  ///
  /// In en, this message translates to:
  /// **'Create and save'**
  String get adjustmentCreateAndSave;

  /// No description provided for @valueNounBalance.
  ///
  /// In en, this message translates to:
  /// **'balance'**
  String get valueNounBalance;

  /// No description provided for @valueNounLimitSpent.
  ///
  /// In en, this message translates to:
  /// **'limit spent'**
  String get valueNounLimitSpent;

  /// No description provided for @valueNounBalanceCap.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get valueNounBalanceCap;

  /// No description provided for @valueNounLimitSpentCap.
  ///
  /// In en, this message translates to:
  /// **'Limit spent'**
  String get valueNounLimitSpentCap;

  /// No description provided for @adjustmentIncreasedBy.
  ///
  /// In en, this message translates to:
  /// **'increased by'**
  String get adjustmentIncreasedBy;

  /// No description provided for @adjustmentDecreasedBy.
  ///
  /// In en, this message translates to:
  /// **'decreased by'**
  String get adjustmentDecreasedBy;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @themeModeSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get themeModeSectionLabel;

  /// No description provided for @themeFamilyDescSignature.
  ///
  /// In en, this message translates to:
  /// **'The classic Kuber look.'**
  String get themeFamilyDescSignature;

  /// No description provided for @themeFamilyDescFlewtube.
  ///
  /// In en, this message translates to:
  /// **'Loud and playful.'**
  String get themeFamilyDescFlewtube;

  /// No description provided for @themeFamilyDescWoofsapp.
  ///
  /// In en, this message translates to:
  /// **'Friendly and familiar.'**
  String get themeFamilyDescWoofsapp;

  /// No description provided for @themeFamilyDescPurrhub.
  ///
  /// In en, this message translates to:
  /// **'Bold yellow on inky black.'**
  String get themeFamilyDescPurrhub;

  /// No description provided for @themeFamilyDescHonkpe.
  ///
  /// In en, this message translates to:
  /// **'Rich and transactional.'**
  String get themeFamilyDescHonkpe;

  /// No description provided for @themeFamilyDescSqueakdin.
  ///
  /// In en, this message translates to:
  /// **'Buttoned-up and work-first.'**
  String get themeFamilyDescSqueakdin;

  /// No description provided for @themeFamilyDescOinkzon.
  ///
  /// In en, this message translates to:
  /// **'Warm and shoppy.'**
  String get themeFamilyDescOinkzon;

  /// No description provided for @applyLabel.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyLabel;

  /// No description provided for @speedDialNote.
  ///
  /// In en, this message translates to:
  /// **'Add Kuber Notes'**
  String get speedDialNote;

  /// No description provided for @billingCycle.
  ///
  /// In en, this message translates to:
  /// **'Billing cycle'**
  String get billingCycle;

  /// No description provided for @billGenerationDaySection.
  ///
  /// In en, this message translates to:
  /// **'Bill generation day'**
  String get billGenerationDaySection;

  /// No description provided for @paymentDueDaySection.
  ///
  /// In en, this message translates to:
  /// **'Payment due day'**
  String get paymentDueDaySection;

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get remindMe;

  /// No description provided for @billReminderSub.
  ///
  /// In en, this message translates to:
  /// **'Notify on the day the bill is generated'**
  String get billReminderSub;

  /// No description provided for @dueReminderSub.
  ///
  /// In en, this message translates to:
  /// **'Notify on the payment due date'**
  String get dueReminderSub;

  /// No description provided for @billGenerationLabel.
  ///
  /// In en, this message translates to:
  /// **'Bill generation'**
  String get billGenerationLabel;

  /// No description provided for @paymentDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment due'**
  String get paymentDueLabel;

  /// No description provided for @dayOfEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'{ordinal} of every month'**
  String dayOfEveryMonth(String ordinal);

  /// No description provided for @billDueCrossMonthHint.
  ///
  /// In en, this message translates to:
  /// **'The bill generates on the {billOrdinal} and payment is due on the {dueOrdinal}, so payment falls in the next month.'**
  String billDueCrossMonthHint(String billOrdinal, String dueOrdinal);

  /// No description provided for @rangeFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get rangeFrom;

  /// No description provided for @rangeTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get rangeTo;

  /// No description provided for @changeView.
  ///
  /// In en, this message translates to:
  /// **'Change view'**
  String get changeView;

  /// No description provided for @iconAndColour.
  ///
  /// In en, this message translates to:
  /// **'Icon & colour'**
  String get iconAndColour;

  /// No description provided for @chooseIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose icon'**
  String get chooseIcon;

  /// No description provided for @chooseColour.
  ///
  /// In en, this message translates to:
  /// **'Choose colour'**
  String get chooseColour;

  /// No description provided for @budgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get budgetsTitle;

  /// No description provided for @activeBudgetsSection.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeBudgetsSection;

  /// No description provided for @pausedAndEnded.
  ///
  /// In en, this message translates to:
  /// **'Paused and ended'**
  String get pausedAndEnded;

  /// No description provided for @gainLabel.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get gainLabel;

  /// No description provided for @returnLabel.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnLabel;

  /// No description provided for @moreCountAccounts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account} other{{count} accounts}}'**
  String moreCountAccounts(int count);

  /// No description provided for @moreCountCategories.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 category} other{{count} categories}}'**
  String moreCountCategories(int count);

  /// No description provided for @moreCountTags.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 tag} other{{count} tags}}'**
  String moreCountTags(int count);

  /// No description provided for @moreCountActive.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String moreCountActive(int count);

  /// No description provided for @moreCountRules.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rule} other{{count} rules}}'**
  String moreCountRules(int count);

  /// No description provided for @moreCountOpen.
  ///
  /// In en, this message translates to:
  /// **'{count} open'**
  String moreCountOpen(int count);

  /// No description provided for @moreCountHoldings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 holding} other{{count} holdings}}'**
  String moreCountHoldings(int count);

  /// No description provided for @netBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'NET BALANCE'**
  String get netBalanceUpper;

  /// No description provided for @netWorthUpper.
  ///
  /// In en, this message translates to:
  /// **'NET WORTH'**
  String get netWorthUpper;

  /// No description provided for @nothingMatchesQuery.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches \"{query}\".'**
  String nothingMatchesQuery(Object query);

  /// No description provided for @searchBudgetsHint.
  ///
  /// In en, this message translates to:
  /// **'Search budgets'**
  String get searchBudgetsHint;

  /// No description provided for @searchRecurringHint.
  ///
  /// In en, this message translates to:
  /// **'Search recurring'**
  String get searchRecurringHint;

  /// No description provided for @searchLoansHint.
  ///
  /// In en, this message translates to:
  /// **'Search loans'**
  String get searchLoansHint;

  /// No description provided for @searchLedgerHint.
  ///
  /// In en, this message translates to:
  /// **'Search people'**
  String get searchLedgerHint;

  /// No description provided for @searchInvestmentsHint.
  ///
  /// In en, this message translates to:
  /// **'Search investments'**
  String get searchInvestmentsHint;

  /// No description provided for @textSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSizeTitle;

  /// No description provided for @textSizeDesc.
  ///
  /// In en, this message translates to:
  /// **'Make text bigger or smaller'**
  String get textSizeDesc;

  /// No description provided for @textSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get textSizeSmall;

  /// No description provided for @textSizeCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get textSizeCompact;

  /// No description provided for @textSizeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get textSizeDefault;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra large'**
  String get textSizeExtraLarge;

  /// No description provided for @textSizePreviewUpper.
  ///
  /// In en, this message translates to:
  /// **'PREVIEW'**
  String get textSizePreviewUpper;

  /// No description provided for @textSizePreviewBody.
  ///
  /// In en, this message translates to:
  /// **'Track your daily expenses, manage budgets, and reach your goals with Kuber.'**
  String get textSizePreviewBody;

  /// No description provided for @textSizePreviewMeta.
  ///
  /// In en, this message translates to:
  /// **'Groceries · Today'**
  String get textSizePreviewMeta;

  /// No description provided for @homeV2GsTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s set up Kuber'**
  String get homeV2GsTitle;

  /// No description provided for @homeV2GsBodyTwoDone.
  ///
  /// In en, this message translates to:
  /// **'Almost there. One more step to go.'**
  String get homeV2GsBodyTwoDone;

  /// No description provided for @homeV2GsStep2.
  ///
  /// In en, this message translates to:
  /// **'Add a transaction yourself'**
  String get homeV2GsStep2;

  /// No description provided for @homeV2GsStep3.
  ///
  /// In en, this message translates to:
  /// **'Set your starting balance'**
  String get homeV2GsStep3;

  /// No description provided for @homeV2GsDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set'**
  String get homeV2GsDoneTitle;

  /// No description provided for @homeV2GsDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber will add more to your Home as you use it.'**
  String get homeV2GsDoneBody;

  /// No description provided for @homeV2GsActAdd.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get homeV2GsActAdd;

  /// No description provided for @homeV2GsActBalance.
  ///
  /// In en, this message translates to:
  /// **'Set balance'**
  String get homeV2GsActBalance;

  /// No description provided for @homeV2GsCloseA11y.
  ///
  /// In en, this message translates to:
  /// **'Close Get started'**
  String get homeV2GsCloseA11y;

  /// No description provided for @homeV2GsClosedSnack.
  ///
  /// In en, this message translates to:
  /// **'Get started is hidden. You can show it again from Settings.'**
  String get homeV2GsClosedSnack;

  /// No description provided for @homeV2ActUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get homeV2ActUndo;

  /// No description provided for @homeV2SetGsTitle.
  ///
  /// In en, this message translates to:
  /// **'Get started card'**
  String get homeV2SetGsTitle;

  /// No description provided for @homeV2SetGsSub.
  ///
  /// In en, this message translates to:
  /// **'Show setup steps on Home'**
  String get homeV2SetGsSub;

  /// No description provided for @homeV2SetSgTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestions on Home'**
  String get homeV2SetSgTitle;

  /// No description provided for @homeV2SetSgSub.
  ///
  /// In en, this message translates to:
  /// **'Tips based on your own transactions'**
  String get homeV2SetSgSub;

  /// No description provided for @homeV2WBalanceEmpty.
  ///
  /// In en, this message translates to:
  /// **'Money in and money out for {month} will show here.'**
  String homeV2WBalanceEmpty(String month);

  /// No description provided for @homeV2WBalanceEmptyAct.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get homeV2WBalanceEmptyAct;

  /// No description provided for @homeV2WRecentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your latest transactions will show here.'**
  String get homeV2WRecentEmptyBody;

  /// No description provided for @homeV2WRecentEmptyAct.
  ///
  /// In en, this message translates to:
  /// **'Import from SMS'**
  String get homeV2WRecentEmptyAct;

  /// No description provided for @homeV2WEditMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more widget available.} other{{count} more widgets available.}}'**
  String homeV2WEditMore(int count);

  /// No description provided for @homeV2EdSecOn.
  ///
  /// In en, this message translates to:
  /// **'On your Home'**
  String get homeV2EdSecOn;

  /// No description provided for @homeV2EdSgTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get homeV2EdSgTitle;

  /// No description provided for @homeV2EdSgSub.
  ///
  /// In en, this message translates to:
  /// **'Tips from your own transactions. Always at the top.'**
  String get homeV2EdSgSub;

  /// No description provided for @homeV2EdSecAuto.
  ///
  /// In en, this message translates to:
  /// **'Turns on when you add transactions'**
  String get homeV2EdSecAuto;

  /// No description provided for @homeV2EdSecMore.
  ///
  /// In en, this message translates to:
  /// **'More widgets'**
  String get homeV2EdSecMore;

  /// No description provided for @homeV2EdAutoNote.
  ///
  /// In en, this message translates to:
  /// **'These show up by themselves once they have something to show. Turn one on to show it now.'**
  String get homeV2EdAutoNote;

  /// No description provided for @homeV2EdAutoStories.
  ///
  /// In en, this message translates to:
  /// **'Turns on when your first money story is ready'**
  String get homeV2EdAutoStories;

  /// No description provided for @homeV2EdAutoStats.
  ///
  /// In en, this message translates to:
  /// **'Turns on after a week of spending'**
  String get homeV2EdAutoStats;

  /// No description provided for @homeV2EdAutoAccounts.
  ///
  /// In en, this message translates to:
  /// **'Turns on when you add a bank account'**
  String get homeV2EdAutoAccounts;

  /// No description provided for @homeV2EdAutoChart.
  ///
  /// In en, this message translates to:
  /// **'Turns on after spending on 3 different days'**
  String get homeV2EdAutoChart;

  /// No description provided for @homeV2EdAutoSms.
  ///
  /// In en, this message translates to:
  /// **'Turns on when bank SMS are waiting'**
  String get homeV2EdAutoSms;

  /// No description provided for @homeV2EdAutoEvents.
  ///
  /// In en, this message translates to:
  /// **'Turns on with your first reminder, EMI, SIP or recurring payment'**
  String get homeV2EdAutoEvents;

  /// No description provided for @homeV2EdAutoBudget.
  ///
  /// In en, this message translates to:
  /// **'Turns on with your first budget'**
  String get homeV2EdAutoBudget;

  /// No description provided for @homeV2EdAutoNotes.
  ///
  /// In en, this message translates to:
  /// **'Turns on with your first note'**
  String get homeV2EdAutoNotes;

  /// No description provided for @homeV2SgNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeV2SgNotNow;

  /// No description provided for @homeV2SgDismissA11y.
  ///
  /// In en, this message translates to:
  /// **'Don\'t suggest this again'**
  String get homeV2SgDismissA11y;

  /// No description provided for @homeV2SgDismissedSnack.
  ///
  /// In en, this message translates to:
  /// **'Okay. Kuber won\'t suggest this again.'**
  String get homeV2SgDismissedSnack;

  /// No description provided for @homeV2SgRecTitle.
  ///
  /// In en, this message translates to:
  /// **'{merchant} shows up every month'**
  String homeV2SgRecTitle(String merchant);

  /// No description provided for @homeV2SgRecBody.
  ///
  /// In en, this message translates to:
  /// **'{amount} around the same date for {months} months. Add it as recurring to see it before it\'s due.'**
  String homeV2SgRecBody(String amount, int months);

  /// No description provided for @homeV2SgRecAct.
  ///
  /// In en, this message translates to:
  /// **'Add as recurring'**
  String get homeV2SgRecAct;

  /// No description provided for @homeV2SgRecDone.
  ///
  /// In en, this message translates to:
  /// **'{merchant} is now a recurring payment.'**
  String homeV2SgRecDone(String merchant);

  /// No description provided for @homeV2SgLoanTitle.
  ///
  /// In en, this message translates to:
  /// **'Paying an EMI?'**
  String get homeV2SgLoanTitle;

  /// No description provided for @homeV2SgLoanBody.
  ///
  /// In en, this message translates to:
  /// **'Your SMS show EMI payments to {lender}. Add the loan to see what\'s left to pay.'**
  String homeV2SgLoanBody(String lender);

  /// No description provided for @homeV2SgLoanAct.
  ///
  /// In en, this message translates to:
  /// **'Add loan'**
  String get homeV2SgLoanAct;

  /// No description provided for @homeV2SgLoanDone.
  ///
  /// In en, this message translates to:
  /// **'Loan added.'**
  String get homeV2SgLoanDone;

  /// No description provided for @homeV2SgInvTitle.
  ///
  /// In en, this message translates to:
  /// **'Investing through a SIP?'**
  String get homeV2SgInvTitle;

  /// No description provided for @homeV2SgInvBody.
  ///
  /// In en, this message translates to:
  /// **'Your SMS show a SIP of {amount} a month. Add it to see all your investments in one place.'**
  String homeV2SgInvBody(String amount);

  /// No description provided for @homeV2SgInvAct.
  ///
  /// In en, this message translates to:
  /// **'Add investment'**
  String get homeV2SgInvAct;

  /// No description provided for @homeV2SgInvDone.
  ///
  /// In en, this message translates to:
  /// **'Investment added.'**
  String get homeV2SgInvDone;

  /// No description provided for @homeV2SgLedTitle.
  ///
  /// In en, this message translates to:
  /// **'Did you lend money to {name}?'**
  String homeV2SgLedTitle(String name);

  /// No description provided for @homeV2SgLedBody.
  ///
  /// In en, this message translates to:
  /// **'You sent {name} {amount} this month. Keep track of it in Lend and borrow.'**
  String homeV2SgLedBody(String name, String amount);

  /// No description provided for @homeV2SgLedNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep track of money you lent?'**
  String get homeV2SgLedNoteTitle;

  /// No description provided for @homeV2SgLedNoteBody.
  ///
  /// In en, this message translates to:
  /// **'Your note \"{note}\" mentions lending money. Add it to Lend and borrow so you don\'t forget.'**
  String homeV2SgLedNoteBody(String note);

  /// No description provided for @homeV2SgLedAct.
  ///
  /// In en, this message translates to:
  /// **'Track it'**
  String get homeV2SgLedAct;

  /// No description provided for @homeV2SgLedDone.
  ///
  /// In en, this message translates to:
  /// **'Added to Lend and borrow.'**
  String get homeV2SgLedDone;

  /// No description provided for @homeV2SgBudTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a budget for {category}?'**
  String homeV2SgBudTitle(String category);

  /// No description provided for @homeV2SgBudBody.
  ///
  /// In en, this message translates to:
  /// **'You spent {amount} on {category} in the last 30 days. A budget tells you when you\'re close.'**
  String homeV2SgBudBody(String amount, String category);

  /// No description provided for @homeV2SgBudAct.
  ///
  /// In en, this message translates to:
  /// **'Set budget'**
  String get homeV2SgBudAct;

  /// No description provided for @homeV2SgBudDone.
  ///
  /// In en, this message translates to:
  /// **'Budget set for {category}.'**
  String homeV2SgBudDone(String category);

  /// No description provided for @homeV2SgCcTitle.
  ///
  /// In en, this message translates to:
  /// **'Add the billing date for {card}'**
  String homeV2SgCcTitle(String card);

  /// No description provided for @homeV2SgCcBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber can then show this cycle\'s spending and when the bill is due.'**
  String get homeV2SgCcBody;

  /// No description provided for @homeV2SgCcAct.
  ///
  /// In en, this message translates to:
  /// **'Set billing date'**
  String get homeV2SgCcAct;

  /// No description provided for @homeV2SgCcDone.
  ///
  /// In en, this message translates to:
  /// **'Billing date saved.'**
  String get homeV2SgCcDone;

  /// No description provided for @homeV2SgAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber about your money'**
  String get homeV2SgAskTitle;

  /// No description provided for @homeV2SgAskBody.
  ///
  /// In en, this message translates to:
  /// **'Try a question like \"How much did I spend on food last month?\"'**
  String get homeV2SgAskBody;

  /// No description provided for @homeV2SgAskAct.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get homeV2SgAskAct;

  /// No description provided for @homeV2SgVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Add transactions by voice'**
  String get homeV2SgVoiceTitle;

  /// No description provided for @homeV2SgVoiceBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the mic in Quick Add and say something like \"200 for lunch\".'**
  String get homeV2SgVoiceBody;

  /// No description provided for @homeV2SgVoiceAct.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get homeV2SgVoiceAct;

  /// No description provided for @homeV2SgWidgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Put Kuber on your home screen'**
  String get homeV2SgWidgetTitle;

  /// No description provided for @homeV2SgWidgetBody.
  ///
  /// In en, this message translates to:
  /// **'See this month\'s spending and add a transaction without opening the app.'**
  String get homeV2SgWidgetBody;

  /// No description provided for @homeV2SgWidgetAct.
  ///
  /// In en, this message translates to:
  /// **'Add widget'**
  String get homeV2SgWidgetAct;

  /// No description provided for @homeV2SgCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your cards in Kuber Cards'**
  String get homeV2SgCardsTitle;

  /// No description provided for @homeV2SgCardsBody.
  ///
  /// In en, this message translates to:
  /// **'Save card details behind your PIN or fingerprint. They stay on this phone.'**
  String get homeV2SgCardsBody;

  /// No description provided for @homeV2SgCardsAct.
  ///
  /// In en, this message translates to:
  /// **'Set up Kuber Cards'**
  String get homeV2SgCardsAct;

  /// No description provided for @homeV33TourName.
  ///
  /// In en, this message translates to:
  /// **'Why Kuber?'**
  String get homeV33TourName;

  /// No description provided for @homeV33TourMoreSub.
  ///
  /// In en, this message translates to:
  /// **'How expense tracking works, and how Kuber helps'**
  String get homeV33TourMoreSub;

  /// No description provided for @homeV33TourCardBody.
  ///
  /// In en, this message translates to:
  /// **'How tracking every expense helps, and what Kuber can do.'**
  String get homeV33TourCardBody;

  /// No description provided for @homeV33TourCardAct.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get homeV33TourCardAct;

  /// No description provided for @homeV33TourCardHideA11y.
  ///
  /// In en, this message translates to:
  /// **'Hide this card'**
  String get homeV33TourCardHideA11y;

  /// No description provided for @homeV33TourCardHidden.
  ///
  /// In en, this message translates to:
  /// **'You can find `Why Kuber` in More.'**
  String get homeV33TourCardHidden;

  /// No description provided for @homeV33TourNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get homeV33TourNext;

  /// No description provided for @homeV33TourDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get homeV33TourDone;

  /// No description provided for @homeV33TourPageA11y.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String homeV33TourPageA11y(int page, int total);

  /// No description provided for @homeV33P1Title.
  ///
  /// In en, this message translates to:
  /// **'Make noting every expense a habit.'**
  String get homeV33P1Title;

  /// No description provided for @homeV33P1SubSms.
  ///
  /// In en, this message translates to:
  /// **'Small expenses count too. Noting is easy, and bank SMS add most of them.'**
  String get homeV33P1SubSms;

  /// No description provided for @homeV33P1Sub.
  ///
  /// In en, this message translates to:
  /// **'Small expenses count too. Kuber makes noting them easy.'**
  String get homeV33P1Sub;

  /// No description provided for @homeV33P1Try.
  ///
  /// In en, this message translates to:
  /// **'Add a transaction'**
  String get homeV33P1Try;

  /// No description provided for @homeV33P1ColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get homeV33P1ColDate;

  /// No description provided for @homeV33P1ColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get homeV33P1ColAmount;

  /// No description provided for @homeV33P1ColSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent on'**
  String get homeV33P1ColSpent;

  /// No description provided for @homeV33P1ColCat.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get homeV33P1ColCat;

  /// No description provided for @homeV33P1A11y.
  ///
  /// In en, this message translates to:
  /// **'Three expenses written in a notebook turn into Kuber transactions, each with a category and an account.'**
  String get homeV33P1A11y;

  /// No description provided for @homeV33DFood.
  ///
  /// In en, this message translates to:
  /// **'Food delivery'**
  String get homeV33DFood;

  /// No description provided for @homeV33DAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto ride'**
  String get homeV33DAuto;

  /// No description provided for @homeV33DMovie.
  ///
  /// In en, this message translates to:
  /// **'Movie tickets'**
  String get homeV33DMovie;

  /// No description provided for @homeV33DCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get homeV33DCoffee;

  /// No description provided for @homeV33DGroc.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get homeV33DGroc;

  /// No description provided for @homeV33CFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get homeV33CFood;

  /// No description provided for @homeV33CTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get homeV33CTransport;

  /// No description provided for @homeV33CFun.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get homeV33CFun;

  /// No description provided for @homeV33CShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get homeV33CShopping;

  /// No description provided for @homeV33ABank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get homeV33ABank;

  /// No description provided for @homeV33ACash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get homeV33ACash;

  /// No description provided for @homeV33ACard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get homeV33ACard;

  /// No description provided for @homeV33DBankName.
  ///
  /// In en, this message translates to:
  /// **'Your Bank'**
  String get homeV33DBankName;

  /// No description provided for @homeV33P2Title.
  ///
  /// In en, this message translates to:
  /// **'Every account. Even credit cards.'**
  String get homeV33P2Title;

  /// No description provided for @homeV33P2Sub.
  ///
  /// In en, this message translates to:
  /// **'Bank, cash and cards, with billing cycles and due dates. Add any category.'**
  String get homeV33P2Sub;

  /// No description provided for @homeV33P2Try.
  ///
  /// In en, this message translates to:
  /// **'Open Accounts'**
  String get homeV33P2Try;

  /// No description provided for @homeV33P2Balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get homeV33P2Balance;

  /// No description provided for @homeV33P2Due.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get homeV33P2Due;

  /// No description provided for @homeV33P2Cycle.
  ///
  /// In en, this message translates to:
  /// **'Billing cycle {start} to {end}'**
  String homeV33P2Cycle(String start, String end);

  /// No description provided for @homeV33P2DueOn.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String homeV33P2DueOn(String date);

  /// No description provided for @homeV33P2PetCare.
  ///
  /// In en, this message translates to:
  /// **'Pet care'**
  String get homeV33P2PetCare;

  /// No description provided for @homeV33P2A11y.
  ///
  /// In en, this message translates to:
  /// **'A bank account, cash and a credit card show their balances. The card shows its billing cycle and due date. A new category, Pet care, joins the others.'**
  String get homeV33P2A11y;

  /// No description provided for @homeV33P3Title.
  ///
  /// In en, this message translates to:
  /// **'Track more than spending.'**
  String get homeV33P3Title;

  /// No description provided for @homeV33P3Sub.
  ///
  /// In en, this message translates to:
  /// **'Budgets, investments, loans, money lent or borrowed, and subscriptions.'**
  String get homeV33P3Sub;

  /// No description provided for @homeV33P3Try.
  ///
  /// In en, this message translates to:
  /// **'Open Upcoming events'**
  String get homeV33P3Try;

  /// No description provided for @homeV33P3Budget.
  ///
  /// In en, this message translates to:
  /// **'Food budget'**
  String get homeV33P3Budget;

  /// No description provided for @homeV33P3BudgetOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {limit}'**
  String homeV33P3BudgetOf(String spent, String limit);

  /// No description provided for @homeV33P3Inv.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get homeV33P3Inv;

  /// No description provided for @homeV33P3InvTypes.
  ///
  /// In en, this message translates to:
  /// **'SIPs, stocks, FDs and more'**
  String get homeV33P3InvTypes;

  /// No description provided for @homeV33P3Loan.
  ///
  /// In en, this message translates to:
  /// **'Home loan'**
  String get homeV33P3Loan;

  /// No description provided for @homeV33P3LoanSub.
  ///
  /// In en, this message translates to:
  /// **'EMI {amount} · {paid} of {total}'**
  String homeV33P3LoanSub(String amount, int paid, int total);

  /// No description provided for @homeV33P3Lent.
  ///
  /// In en, this message translates to:
  /// **'{name} owes you'**
  String homeV33P3Lent(String name);

  /// No description provided for @homeV33P3Borrowed.
  ///
  /// In en, this message translates to:
  /// **'You owe {name}'**
  String homeV33P3Borrowed(String name);

  /// No description provided for @homeV33P3Subs.
  ///
  /// In en, this message translates to:
  /// **'Streaming plan'**
  String get homeV33P3Subs;

  /// No description provided for @homeV33P3SubsSub.
  ///
  /// In en, this message translates to:
  /// **'{amount} a month'**
  String homeV33P3SubsSub(String amount);

  /// No description provided for @homeV33P3Renews.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String homeV33P3Renews(String date);

  /// No description provided for @homeV33P3Next.
  ///
  /// In en, this message translates to:
  /// **'Next {date}'**
  String homeV33P3Next(String date);

  /// No description provided for @homeV33P3A11y.
  ///
  /// In en, this message translates to:
  /// **'A budget fills, an investment grows, a loan EMI is paid, money lent and borrowed shows up, and a subscription renews.'**
  String get homeV33P3A11y;

  /// No description provided for @homeV33P4Title.
  ///
  /// In en, this message translates to:
  /// **'Your spending, at a glance.'**
  String get homeV33P4Title;

  /// No description provided for @homeV33P4Sub.
  ///
  /// In en, this message translates to:
  /// **'Every transaction in one searchable history, with many ways to analyze it.'**
  String get homeV33P4Sub;

  /// No description provided for @homeV33P4Try.
  ///
  /// In en, this message translates to:
  /// **'Open Analytics'**
  String get homeV33P4Try;

  /// No description provided for @homeV33P4Search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get homeV33P4Search;

  /// No description provided for @homeV33P4Query.
  ///
  /// In en, this message translates to:
  /// **'food'**
  String get homeV33P4Query;

  /// No description provided for @homeV33P4Today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeV33P4Today;

  /// No description provided for @homeV33P4Yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get homeV33P4Yesterday;

  /// No description provided for @homeV33P4ByCat.
  ///
  /// In en, this message translates to:
  /// **'By category'**
  String get homeV33P4ByCat;

  /// No description provided for @homeV33P4Monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get homeV33P4Monthly;

  /// No description provided for @homeV33P4Compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get homeV33P4Compare;

  /// No description provided for @homeV33P4A11y.
  ///
  /// In en, this message translates to:
  /// **'A searchable history narrows to food. Then charts show spending by category, by month, and this month against last month.'**
  String get homeV33P4A11y;

  /// No description provided for @homeV33P5Title.
  ///
  /// In en, this message translates to:
  /// **'Go further when you want.'**
  String get homeV33P5Title;

  /// No description provided for @homeV33P5Ask.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get homeV33P5Ask;

  /// No description provided for @homeV33P5AskLine.
  ///
  /// In en, this message translates to:
  /// **'Ask about your money, answered on your phone.'**
  String get homeV33P5AskLine;

  /// No description provided for @homeV33P5Cards.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards'**
  String get homeV33P5Cards;

  /// No description provided for @homeV33P5CardsLine.
  ///
  /// In en, this message translates to:
  /// **'Your cards, encrypted and kept on your phone.'**
  String get homeV33P5CardsLine;

  /// No description provided for @homeV33P5Notes.
  ///
  /// In en, this message translates to:
  /// **'Kuber Notes'**
  String get homeV33P5Notes;

  /// No description provided for @homeV33P5NotesLine.
  ///
  /// In en, this message translates to:
  /// **'Notes that do the math and add transactions.'**
  String get homeV33P5NotesLine;

  /// No description provided for @homeV33P5Calc.
  ///
  /// In en, this message translates to:
  /// **'Calculators and tools'**
  String get homeV33P5Calc;

  /// No description provided for @homeV33P5CalcLine.
  ///
  /// In en, this message translates to:
  /// **'EMI, SIP, tax and more.'**
  String get homeV33P5CalcLine;

  /// No description provided for @homeV33P5Rem.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get homeV33P5Rem;

  /// No description provided for @homeV33P5RemLine.
  ///
  /// In en, this message translates to:
  /// **'Never miss a bill.'**
  String get homeV33P5RemLine;

  /// No description provided for @homeV33P5Try.
  ///
  /// In en, this message translates to:
  /// **'Open Signature tools'**
  String get homeV33P5Try;

  /// No description provided for @homeV33P5AskQ.
  ///
  /// In en, this message translates to:
  /// **'How much on food this month?'**
  String get homeV33P5AskQ;

  /// No description provided for @homeV33P5AskA.
  ///
  /// In en, this message translates to:
  /// **'{amount} so far, 70% of your Food budget.'**
  String homeV33P5AskA(String amount);

  /// No description provided for @homeV33P5NoteName.
  ///
  /// In en, this message translates to:
  /// **'Goa trip'**
  String get homeV33P5NoteName;

  /// No description provided for @homeV33P5Hotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get homeV33P5Hotel;

  /// No description provided for @homeV33P5Taxi.
  ///
  /// In en, this message translates to:
  /// **'Taxi'**
  String get homeV33P5Taxi;

  /// No description provided for @homeV33P5Travel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get homeV33P5Travel;

  /// No description provided for @homeV33P5SipCalc.
  ///
  /// In en, this message translates to:
  /// **'SIP calculator'**
  String get homeV33P5SipCalc;

  /// No description provided for @homeV33P5PerMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} a month'**
  String homeV33P5PerMonth(String amount);

  /// No description provided for @homeV33P5Rate.
  ///
  /// In en, this message translates to:
  /// **'{rate}% a year'**
  String homeV33P5Rate(int rate);

  /// No description provided for @homeV33P5Years.
  ///
  /// In en, this message translates to:
  /// **'{n} years'**
  String homeV33P5Years(int n);

  /// No description provided for @homeV33P5RemTitle.
  ///
  /// In en, this message translates to:
  /// **'Electricity bill'**
  String get homeV33P5RemTitle;

  /// No description provided for @homeV33P5RemDue.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow · {amount}'**
  String homeV33P5RemDue(String amount);

  /// No description provided for @homeV33P5A11y.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber answers a question, a card turns over, a note adds up and becomes a transaction, a calculator shows a result, and a bill reminder arrives.'**
  String get homeV33P5A11y;

  /// No description provided for @homeV33EdNeedsTxn.
  ///
  /// In en, this message translates to:
  /// **'Appears after your first transaction'**
  String get homeV33EdNeedsTxn;

  /// No description provided for @homeV33SgQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Add in one line with Quick Add'**
  String get homeV33SgQuickTitle;

  /// No description provided for @homeV33SgQuickBody.
  ///
  /// In en, this message translates to:
  /// **'Type something like \"250 lunch\" or tap the mic and say it. Kuber turns it into a transaction.'**
  String get homeV33SgQuickBody;

  /// No description provided for @homeV33SgQuickAct.
  ///
  /// In en, this message translates to:
  /// **'Try Quick Add'**
  String get homeV33SgQuickAct;

  /// No description provided for @homeV33SgSmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Let bank SMS add your expenses'**
  String get homeV33SgSmsTitle;

  /// No description provided for @homeV33SgSmsBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber can read bank SMS on this phone and add most transactions for you. They never leave your phone.'**
  String get homeV33SgSmsBody;

  /// No description provided for @homeV33SgSmsAct.
  ///
  /// In en, this message translates to:
  /// **'Import from SMS'**
  String get homeV33SgSmsAct;

  /// No description provided for @homeV33GsBodyFresh.
  ///
  /// In en, this message translates to:
  /// **'Check your accounts, then add your first transaction. It takes a minute.'**
  String get homeV33GsBodyFresh;

  /// No description provided for @homeV33GsProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of 2 done'**
  String homeV33GsProgress(int done);

  /// No description provided for @homeV33GsActAccounts.
  ///
  /// In en, this message translates to:
  /// **'View accounts'**
  String get homeV33GsActAccounts;

  /// No description provided for @homeV33GsStepAccounts.
  ///
  /// In en, this message translates to:
  /// **'Set up accounts'**
  String get homeV33GsStepAccounts;

  /// No description provided for @freqEveryNWeeks.
  ///
  /// In en, this message translates to:
  /// **'Every {count} weeks'**
  String freqEveryNWeeks(String count);

  /// No description provided for @freqEveryNMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {count} months'**
  String freqEveryNMonths(String count);

  /// No description provided for @freqEveryNYears.
  ///
  /// In en, this message translates to:
  /// **'Every {count} years'**
  String freqEveryNYears(String count);

  /// No description provided for @weeksLabel.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeksLabel;

  /// No description provided for @monthsLabel.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get monthsLabel;

  /// No description provided for @yearsLabel.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get yearsLabel;

  /// No description provided for @intervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of 1 or more'**
  String get intervalInvalid;

  /// No description provided for @cadenceThen.
  ///
  /// In en, this message translates to:
  /// **'then {interval}'**
  String cadenceThen(String interval);

  /// No description provided for @notifItemMissing.
  ///
  /// In en, this message translates to:
  /// **'This item no longer exists.'**
  String get notifItemMissing;

  /// No description provided for @nextBackupOn.
  ///
  /// In en, this message translates to:
  /// **'Next: {date}, on app open'**
  String nextBackupOn(String date);

  /// No description provided for @nextBackupNextOpen.
  ///
  /// In en, this message translates to:
  /// **'Next: on next app open'**
  String get nextBackupNextOpen;

  /// No description provided for @backupsAreOn.
  ///
  /// In en, this message translates to:
  /// **'Backups are on'**
  String get backupsAreOn;

  /// No description provided for @backupsAreOnDesc.
  ///
  /// In en, this message translates to:
  /// **'Your first scheduled backup runs on your next app open. Or back up now to save a copy immediately.'**
  String get backupsAreOnDesc;

  /// No description provided for @msWhenTitle.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get msWhenTitle;

  /// No description provided for @msWhenTitleEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI schedule'**
  String get msWhenTitleEmi;

  /// No description provided for @msWhenTitleReminder.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get msWhenTitleReminder;

  /// No description provided for @msWhenDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get msWhenDaily;

  /// No description provided for @msWhenWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get msWhenWeekly;

  /// No description provided for @msWhenMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get msWhenMonthly;

  /// No description provided for @msWhenQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get msWhenQuarterly;

  /// No description provided for @msWhenHalfYearly.
  ///
  /// In en, this message translates to:
  /// **'Every 6 months'**
  String get msWhenHalfYearly;

  /// No description provided for @msWhenYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get msWhenYearly;

  /// No description provided for @msWhenCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get msWhenCustom;

  /// No description provided for @msWhenOnce.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get msWhenOnce;

  /// No description provided for @msWhenEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get msWhenEvery;

  /// No description provided for @msWhenUnitDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get msWhenUnitDays;

  /// No description provided for @msWhenUnitWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get msWhenUnitWeeks;

  /// No description provided for @msWhenUnitMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get msWhenUnitMonths;

  /// No description provided for @msWhenUnitYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get msWhenUnitYears;

  /// No description provided for @msWhenStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts on'**
  String get msWhenStartsOn;

  /// No description provided for @msWhenOnDay.
  ///
  /// In en, this message translates to:
  /// **'On day'**
  String get msWhenOnDay;

  /// No description provided for @msWhenOnDayValue.
  ///
  /// In en, this message translates to:
  /// **'{ordinal} of the month'**
  String msWhenOnDayValue(String ordinal);

  /// No description provided for @msWhenOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get msWhenOn;

  /// No description provided for @msWhenEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get msWhenEnds;

  /// No description provided for @msWhenEndsNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get msWhenEndsNever;

  /// No description provided for @msWhenEndsOnDate.
  ///
  /// In en, this message translates to:
  /// **'On a date'**
  String get msWhenEndsOnDate;

  /// No description provided for @msWhenEndsAfter.
  ///
  /// In en, this message translates to:
  /// **'After'**
  String get msWhenEndsAfter;

  /// No description provided for @msWhenEndDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get msWhenEndDate;

  /// No description provided for @msWhenTimes.
  ///
  /// In en, this message translates to:
  /// **'times'**
  String get msWhenTimes;

  /// No description provided for @msWhenLockedMonthly.
  ///
  /// In en, this message translates to:
  /// **'Repeats every month'**
  String get msWhenLockedMonthly;

  /// No description provided for @msWhenLockedHint.
  ///
  /// In en, this message translates to:
  /// **'EMIs are monthly'**
  String get msWhenLockedHint;

  /// No description provided for @msWhenFirstEmi.
  ///
  /// In en, this message translates to:
  /// **'First EMI'**
  String get msWhenFirstEmi;

  /// No description provided for @msWhenEmiDay.
  ///
  /// In en, this message translates to:
  /// **'EMI day'**
  String get msWhenEmiDay;

  /// No description provided for @msWhenEmiDayValue.
  ///
  /// In en, this message translates to:
  /// **'{ordinal} of every month'**
  String msWhenEmiDayValue(String ordinal);

  /// No description provided for @msWhenNumberOfEmis.
  ///
  /// In en, this message translates to:
  /// **'Number of EMIs'**
  String get msWhenNumberOfEmis;

  /// No description provided for @msWhenLastEmi.
  ///
  /// In en, this message translates to:
  /// **'Last EMI'**
  String get msWhenLastEmi;

  /// No description provided for @msWhenEveryUnitDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get msWhenEveryUnitDay;

  /// No description provided for @msWhenEveryUnitWeek.
  ///
  /// In en, this message translates to:
  /// **'Every week'**
  String get msWhenEveryUnitWeek;

  /// No description provided for @msWhenEveryUnitMonth.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get msWhenEveryUnitMonth;

  /// No description provided for @msWhenEveryUnitYear.
  ///
  /// In en, this message translates to:
  /// **'Every year'**
  String get msWhenEveryUnitYear;

  /// No description provided for @msWhenEveryNDays.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String msWhenEveryNDays(String n);

  /// No description provided for @msWhenEveryNWeeks.
  ///
  /// In en, this message translates to:
  /// **'Every {n} weeks'**
  String msWhenEveryNWeeks(String n);

  /// No description provided for @msWhenEveryNMonths.
  ///
  /// In en, this message translates to:
  /// **'Every {n} months'**
  String msWhenEveryNMonths(String n);

  /// No description provided for @msWhenEveryNYears.
  ///
  /// In en, this message translates to:
  /// **'Every {n} years'**
  String msWhenEveryNYears(String n);

  /// No description provided for @msWhenAnchorWeekday.
  ///
  /// In en, this message translates to:
  /// **'on {weekday}'**
  String msWhenAnchorWeekday(String weekday);

  /// No description provided for @msWhenAnchorDay.
  ///
  /// In en, this message translates to:
  /// **'on the {ordinal}'**
  String msWhenAnchorDay(String ordinal);

  /// No description provided for @msWhenAnchorDate.
  ///
  /// In en, this message translates to:
  /// **'on {date}'**
  String msWhenAnchorDate(String date);

  /// No description provided for @msWhenSentence.
  ///
  /// In en, this message translates to:
  /// **'{interval}{anchor}, from {start}, {end}.'**
  String msWhenSentence(
    String interval,
    String anchor,
    String start,
    String end,
  );

  /// No description provided for @msWhenEndNever.
  ///
  /// In en, this message translates to:
  /// **'no end'**
  String get msWhenEndNever;

  /// No description provided for @msWhenEndUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String msWhenEndUntil(String date);

  /// No description provided for @msWhenEndTimes.
  ///
  /// In en, this message translates to:
  /// **'{n} times'**
  String msWhenEndTimes(String n);

  /// No description provided for @msWhenEndEmis.
  ///
  /// In en, this message translates to:
  /// **'{n} EMIs'**
  String msWhenEndEmis(String n);

  /// No description provided for @msWhenOnceSentence.
  ///
  /// In en, this message translates to:
  /// **'On {date}.'**
  String msWhenOnceSentence(String date);

  /// No description provided for @msWhenLastOn.
  ///
  /// In en, this message translates to:
  /// **'Last on {date}'**
  String msWhenLastOn(String date);

  /// No description provided for @msWhenLastEmiOn.
  ///
  /// In en, this message translates to:
  /// **'Last EMI {date}'**
  String msWhenLastEmiOn(String date);

  /// No description provided for @msWhenCountTotal.
  ///
  /// In en, this message translates to:
  /// **'{n} times in all'**
  String msWhenCountTotal(String n);

  /// No description provided for @msWhenFlagNext.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get msWhenFlagNext;

  /// No description provided for @msWhenFlagToday.
  ///
  /// In en, this message translates to:
  /// **'due today'**
  String get msWhenFlagToday;

  /// No description provided for @msWhenFlagLastDay.
  ///
  /// In en, this message translates to:
  /// **'last day'**
  String get msWhenFlagLastDay;

  /// No description provided for @msWhenMonthEnd.
  ///
  /// In en, this message translates to:
  /// **'In shorter months, this falls on the last day.'**
  String get msWhenMonthEnd;

  /// No description provided for @msWhenErrEndBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'End date must be after the start date.'**
  String get msWhenErrEndBeforeStart;

  /// No description provided for @msWhenErrCount.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 or more.'**
  String get msWhenErrCount;

  /// No description provided for @msWhenErrCountPreview.
  ///
  /// In en, this message translates to:
  /// **'Enter how many times, 1 or more.'**
  String get msWhenErrCountPreview;

  /// No description provided for @msCalculated.
  ///
  /// In en, this message translates to:
  /// **'Calculated'**
  String get msCalculated;

  /// No description provided for @msViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get msViewDetails;

  /// No description provided for @msOpenInCalculator.
  ///
  /// In en, this message translates to:
  /// **'Open in a calculator'**
  String get msOpenInCalculator;

  /// No description provided for @msAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced options'**
  String get msAdvanced;

  /// No description provided for @msAdvancedSubLoan.
  ///
  /// In en, this message translates to:
  /// **'Interest type, loan numbers, already running, spending'**
  String get msAdvancedSubLoan;

  /// No description provided for @msAlreadyRunning.
  ///
  /// In en, this message translates to:
  /// **'Already running?'**
  String get msAlreadyRunning;

  /// No description provided for @msAlreadyRunningSubLoan.
  ///
  /// In en, this message translates to:
  /// **'This loan started before today'**
  String get msAlreadyRunningSubLoan;

  /// No description provided for @msAlreadyRunningSubInv.
  ///
  /// In en, this message translates to:
  /// **'I invested before today'**
  String get msAlreadyRunningSubInv;

  /// No description provided for @msOpeningNote.
  ///
  /// In en, this message translates to:
  /// **'Opening values never change any account balance.'**
  String get msOpeningNote;

  /// No description provided for @msFromLoans.
  ///
  /// In en, this message translates to:
  /// **'From Loans'**
  String get msFromLoans;

  /// No description provided for @msFromInvestments.
  ///
  /// In en, this message translates to:
  /// **'From Investments'**
  String get msFromInvestments;

  /// No description provided for @msSource.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String msSource(String name);

  /// No description provided for @msSourceRule.
  ///
  /// In en, this message translates to:
  /// **'From {name} · Recurring'**
  String msSourceRule(String name);

  /// No description provided for @msFilledFrom.
  ///
  /// In en, this message translates to:
  /// **'Filled from {name}'**
  String msFilledFrom(String name);

  /// No description provided for @msFromCalculator.
  ///
  /// In en, this message translates to:
  /// **'From {calculator}'**
  String msFromCalculator(String calculator);

  /// No description provided for @msPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get msPaused;

  /// No description provided for @msEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get msEnded;

  /// No description provided for @msClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get msClosed;

  /// No description provided for @msExample.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get msExample;

  /// No description provided for @msBusy.
  ///
  /// In en, this message translates to:
  /// **'Processing, try again in a moment'**
  String get msBusy;

  /// No description provided for @msLoansTotalOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total outstanding'**
  String get msLoansTotalOutstanding;

  /// No description provided for @msLoansMonthlyEmis.
  ///
  /// In en, this message translates to:
  /// **'Monthly EMIs'**
  String get msLoansMonthlyEmis;

  /// No description provided for @msLoansNextEmiLine.
  ///
  /// In en, this message translates to:
  /// **'Next EMI {date} · {name} · {amount}'**
  String msLoansNextEmiLine(String date, String name, String amount);

  /// No description provided for @msLoansActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get msLoansActive;

  /// No description provided for @msLoansRowSub.
  ///
  /// In en, this message translates to:
  /// **'{amount} EMI · next {date}'**
  String msLoansRowSub(String amount, String date);

  /// No description provided for @msLoansLeft.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get msLoansLeft;

  /// No description provided for @msLoansProgress.
  ///
  /// In en, this message translates to:
  /// **'{paid} of {total} EMIs paid'**
  String msLoansProgress(String paid, String total);

  /// No description provided for @msLoansPaidCount.
  ///
  /// In en, this message translates to:
  /// **'{paid} EMIs paid'**
  String msLoansPaidCount(String paid);

  /// No description provided for @msLoansEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No loans yet'**
  String get msLoansEmptyTitle;

  /// No description provided for @msLoansEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a loan to track its EMIs, what you still owe, and the interest you pay.'**
  String get msLoansEmptyBody;

  /// No description provided for @msLoansFab.
  ///
  /// In en, this message translates to:
  /// **'Add loan'**
  String get msLoansFab;

  /// No description provided for @msLoansAdd.
  ///
  /// In en, this message translates to:
  /// **'Add loan'**
  String get msLoansAdd;

  /// No description provided for @msLoansEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit loan'**
  String get msLoansEdit;

  /// No description provided for @msLoansType.
  ///
  /// In en, this message translates to:
  /// **'Loan type'**
  String get msLoansType;

  /// No description provided for @msLoansName.
  ///
  /// In en, this message translates to:
  /// **'Loan name'**
  String get msLoansName;

  /// No description provided for @msLoansLender.
  ///
  /// In en, this message translates to:
  /// **'Lender'**
  String get msLoansLender;

  /// No description provided for @msLoansEmiAmount.
  ///
  /// In en, this message translates to:
  /// **'EMI amount'**
  String get msLoansEmiAmount;

  /// No description provided for @msLoansPayFrom.
  ///
  /// In en, this message translates to:
  /// **'Pay from'**
  String get msLoansPayFrom;

  /// No description provided for @msLoansRecordEmis.
  ///
  /// In en, this message translates to:
  /// **'Record EMIs'**
  String get msLoansRecordEmis;

  /// No description provided for @msLoansRecordAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatically'**
  String get msLoansRecordAuto;

  /// No description provided for @msLoansRecordAutoHelp.
  ///
  /// In en, this message translates to:
  /// **'On the EMI day, Kuber records the EMI from {account}.'**
  String msLoansRecordAutoHelp(String account);

  /// No description provided for @msLoansRecordManual.
  ///
  /// In en, this message translates to:
  /// **'I record them myself'**
  String get msLoansRecordManual;

  /// No description provided for @msLoansSave.
  ///
  /// In en, this message translates to:
  /// **'Save loan'**
  String get msLoansSave;

  /// No description provided for @msLoansSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get msLoansSaveChanges;

  /// No description provided for @msLoansInterestType.
  ///
  /// In en, this message translates to:
  /// **'Interest type'**
  String get msLoansInterestType;

  /// No description provided for @msLoansReducing.
  ///
  /// In en, this message translates to:
  /// **'Reducing balance'**
  String get msLoansReducing;

  /// No description provided for @msLoansReducingSub.
  ///
  /// In en, this message translates to:
  /// **'Most bank loans'**
  String get msLoansReducingSub;

  /// No description provided for @msLoansFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat rate'**
  String get msLoansFlat;

  /// No description provided for @msLoansFlatSub.
  ///
  /// In en, this message translates to:
  /// **'Many car, personal and consumer loans'**
  String get msLoansFlatSub;

  /// No description provided for @msLoansIo.
  ///
  /// In en, this message translates to:
  /// **'Interest-only period first'**
  String get msLoansIo;

  /// No description provided for @msLoansIoSub.
  ///
  /// In en, this message translates to:
  /// **'Pre-EMI, then regular EMIs'**
  String get msLoansIoSub;

  /// No description provided for @msLoansIoMonths.
  ///
  /// In en, this message translates to:
  /// **'Interest-only months'**
  String get msLoansIoMonths;

  /// No description provided for @msLoansIoNotice.
  ///
  /// In en, this message translates to:
  /// **'{io} a month until {date}, then {emi} a month for {n} months.'**
  String msLoansIoNotice(String io, String date, String emi, String n);

  /// No description provided for @msLoansNumbers.
  ///
  /// In en, this message translates to:
  /// **'Loan numbers'**
  String get msLoansNumbers;

  /// No description provided for @msLoansPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get msLoansPrincipal;

  /// No description provided for @msLoansRate.
  ///
  /// In en, this message translates to:
  /// **'Interest rate'**
  String get msLoansRate;

  /// No description provided for @msLoansTenure.
  ///
  /// In en, this message translates to:
  /// **'Tenure'**
  String get msLoansTenure;

  /// No description provided for @msLoansEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI'**
  String get msLoansEmi;

  /// No description provided for @msLoansYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get msLoansYears;

  /// No description provided for @msLoansMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get msLoansMonths;

  /// No description provided for @msLoansTotalPayable.
  ///
  /// In en, this message translates to:
  /// **'Total payable · optional'**
  String get msLoansTotalPayable;

  /// No description provided for @msLoansTotalPayableHint.
  ///
  /// In en, this message translates to:
  /// **'Use instead of the rate'**
  String get msLoansTotalPayableHint;

  /// No description provided for @msLoansOrderHelp.
  ///
  /// In en, this message translates to:
  /// **'Filled in order: {a}, {b}, {c}.'**
  String msLoansOrderHelp(String a, String b, String c);

  /// No description provided for @msLoansSwapHelp.
  ///
  /// In en, this message translates to:
  /// **'You typed the {field}, so {other} (filled first) is now calculated.'**
  String msLoansSwapHelp(String field, String other);

  /// No description provided for @msLoansPreview.
  ///
  /// In en, this message translates to:
  /// **'EMI {emi} · ends {month} · total interest {interest}'**
  String msLoansPreview(String emi, String month, String interest);

  /// No description provided for @msLoansPreviewZero.
  ///
  /// In en, this message translates to:
  /// **'EMI {emi} · ends {month} · no interest'**
  String msLoansPreviewZero(String emi, String month);

  /// No description provided for @msLoansMismatchMore.
  ///
  /// In en, this message translates to:
  /// **'Your EMI is {diff} more than calculated. We\'ll use your EMI.'**
  String msLoansMismatchMore(String diff);

  /// No description provided for @msLoansMismatchLess.
  ///
  /// In en, this message translates to:
  /// **'Your EMI is {diff} less than calculated. We\'ll use your EMI.'**
  String msLoansMismatchLess(String diff);

  /// No description provided for @msLoansErrNeverEnds.
  ///
  /// In en, this message translates to:
  /// **'This EMI doesn\'t cover the interest, so the loan would never end.'**
  String get msLoansErrNeverEnds;

  /// No description provided for @msLoansErrNeverEndsPreview.
  ///
  /// In en, this message translates to:
  /// **'Monthly interest is {interest}. Enter an EMI above that.'**
  String msLoansErrNeverEndsPreview(String interest);

  /// No description provided for @msLoansErrTotalLow.
  ///
  /// In en, this message translates to:
  /// **'This is less than the principal. Check the numbers.'**
  String get msLoansErrTotalLow;

  /// No description provided for @msLoansRun1.
  ///
  /// In en, this message translates to:
  /// **'I know the original loan details'**
  String get msLoansRun1;

  /// No description provided for @msLoansRun1Sub.
  ///
  /// In en, this message translates to:
  /// **'Kuber works out what you\'ve paid'**
  String get msLoansRun1Sub;

  /// No description provided for @msLoansRun2.
  ///
  /// In en, this message translates to:
  /// **'I know what\'s outstanding today'**
  String get msLoansRun2;

  /// No description provided for @msLoansRun2Sub.
  ///
  /// In en, this message translates to:
  /// **'From a bank statement'**
  String get msLoansRun2Sub;

  /// No description provided for @msLoansRun3.
  ///
  /// In en, this message translates to:
  /// **'Just track the EMI'**
  String get msLoansRun3;

  /// No description provided for @msLoansRun3Sub.
  ///
  /// In en, this message translates to:
  /// **'No principal and interest split'**
  String get msLoansRun3Sub;

  /// No description provided for @msLoansEmisPaid.
  ///
  /// In en, this message translates to:
  /// **'EMIs paid'**
  String get msLoansEmisPaid;

  /// No description provided for @msLoansPrincipalPaid.
  ///
  /// In en, this message translates to:
  /// **'Principal paid'**
  String get msLoansPrincipalPaid;

  /// No description provided for @msLoansInterestPaid.
  ///
  /// In en, this message translates to:
  /// **'Interest paid'**
  String get msLoansInterestPaid;

  /// No description provided for @msLoansOutstandingToday.
  ///
  /// In en, this message translates to:
  /// **'Outstanding today'**
  String get msLoansOutstandingToday;

  /// No description provided for @msLoansRun1Help.
  ///
  /// In en, this message translates to:
  /// **'Worked out from the loan numbers and your first EMI, {date}. Tap any value to change it.'**
  String msLoansRun1Help(String date);

  /// No description provided for @msLoansAdjustment.
  ///
  /// In en, this message translates to:
  /// **'We\'ll use your figure and add the difference as an adjustment: {diff}.'**
  String msLoansAdjustment(String diff);

  /// No description provided for @msLoansEmisLeft.
  ///
  /// In en, this message translates to:
  /// **'EMIs left'**
  String get msLoansEmisLeft;

  /// No description provided for @msLoansEmisLeftValue.
  ///
  /// In en, this message translates to:
  /// **'{n} · last in {month}'**
  String msLoansEmisLeftValue(String n, String month);

  /// No description provided for @msLoansPastTotals.
  ///
  /// In en, this message translates to:
  /// **'Past totals · optional'**
  String get msLoansPastTotals;

  /// No description provided for @msLoansPastTotalsSub.
  ///
  /// In en, this message translates to:
  /// **'Principal and interest paid'**
  String get msLoansPastTotalsSub;

  /// No description provided for @msLoansRun3Notice.
  ///
  /// In en, this message translates to:
  /// **'Kuber records each {emi} EMI on the {ordinal}. You won\'t see principal, interest or what you owe until you add the loan numbers.'**
  String msLoansRun3Notice(String emi, String ordinal);

  /// No description provided for @msLoansSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get msLoansSpending;

  /// No description provided for @msLoansOnlyInterest.
  ///
  /// In en, this message translates to:
  /// **'Count only interest as expense'**
  String get msLoansOnlyInterest;

  /// No description provided for @msLoansOnlyInterestHelp.
  ///
  /// In en, this message translates to:
  /// **'Principal is counted as a transfer to this loan. Your bank balance still goes down by the full EMI.'**
  String get msLoansOnlyInterestHelp;

  /// No description provided for @msLoansFutureOnly.
  ///
  /// In en, this message translates to:
  /// **'This applies to future EMIs only. EMIs already recorded keep the way they were counted.'**
  String get msLoansFutureOnly;

  /// No description provided for @msLoansOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get msLoansOutstanding;

  /// No description provided for @msLoansEndsOn.
  ///
  /// In en, this message translates to:
  /// **'Ends {month}'**
  String msLoansEndsOn(String month);

  /// No description provided for @msLoansNextEmi.
  ///
  /// In en, this message translates to:
  /// **'Next EMI · {date}'**
  String msLoansNextEmi(String date);

  /// No description provided for @msLoansSplit.
  ///
  /// In en, this message translates to:
  /// **'EMI split'**
  String get msLoansSplit;

  /// No description provided for @msLoansPrincipalL.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get msLoansPrincipalL;

  /// No description provided for @msLoansInterestL.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get msLoansInterestL;

  /// No description provided for @msLoansTotalInterest.
  ///
  /// In en, this message translates to:
  /// **'Total interest'**
  String get msLoansTotalInterest;

  /// No description provided for @msLoansRecordExtra.
  ///
  /// In en, this message translates to:
  /// **'Record extra payment'**
  String get msLoansRecordExtra;

  /// No description provided for @msLoansChangeRate.
  ///
  /// In en, this message translates to:
  /// **'Change interest rate'**
  String get msLoansChangeRate;

  /// No description provided for @msLoansCloseLoan.
  ///
  /// In en, this message translates to:
  /// **'Close loan'**
  String get msLoansCloseLoan;

  /// No description provided for @msLoansOutstandingTab.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get msLoansOutstandingTab;

  /// No description provided for @msLoansSplitTab.
  ///
  /// In en, this message translates to:
  /// **'Principal vs interest'**
  String get msLoansSplitTab;

  /// No description provided for @msLoansMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get msLoansMonth;

  /// No description provided for @msLoansYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get msLoansYear;

  /// No description provided for @msLoansBeforeKuber.
  ///
  /// In en, this message translates to:
  /// **'Before Kuber'**
  String get msLoansBeforeKuber;

  /// No description provided for @msLoansNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get msLoansNext;

  /// No description provided for @msLoansRowSplit.
  ///
  /// In en, this message translates to:
  /// **'P {principal} · I {interest}'**
  String msLoansRowSplit(String principal, String interest);

  /// No description provided for @msLoansRowBal.
  ///
  /// In en, this message translates to:
  /// **'Bal {balance}'**
  String msLoansRowBal(String balance);

  /// No description provided for @msLoansInterestOnly.
  ///
  /// In en, this message translates to:
  /// **'Interest only'**
  String get msLoansInterestOnly;

  /// No description provided for @msLoansEventExtra.
  ///
  /// In en, this message translates to:
  /// **'Extra payment {amount} · {date}'**
  String msLoansEventExtra(String amount, String date);

  /// No description provided for @msLoansEventExtraSubTenure.
  ///
  /// In en, this message translates to:
  /// **'Reduce tenure · balance after {balance}'**
  String msLoansEventExtraSubTenure(String balance);

  /// No description provided for @msLoansEventExtraSubEmi.
  ///
  /// In en, this message translates to:
  /// **'Reduce EMI · balance after {balance}'**
  String msLoansEventExtraSubEmi(String balance);

  /// No description provided for @msLoansEventRate.
  ///
  /// In en, this message translates to:
  /// **'Rate {oldRate} → {newRate} · from {date}'**
  String msLoansEventRate(String oldRate, String newRate, String date);

  /// No description provided for @msLoansEventRateSubTenure.
  ///
  /// In en, this message translates to:
  /// **'Adjust tenure · EMI stays {emi}'**
  String msLoansEventRateSubTenure(String emi);

  /// No description provided for @msLoansEventRateSubEmi.
  ///
  /// In en, this message translates to:
  /// **'Adjust EMI · new EMI {emi}'**
  String msLoansEventRateSubEmi(String emi);

  /// No description provided for @msLoansEventCharge.
  ///
  /// In en, this message translates to:
  /// **'Charge {amount} · {date}'**
  String msLoansEventCharge(String amount, String date);

  /// No description provided for @msLoansEventRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular EMIs start · {date}'**
  String msLoansEventRegular(String date);

  /// No description provided for @msLoansYearSub.
  ///
  /// In en, this message translates to:
  /// **'{n} EMIs · {paid} paid'**
  String msLoansYearSub(String n, String paid);

  /// No description provided for @msLoansYearEnd.
  ///
  /// In en, this message translates to:
  /// **'balance at year end'**
  String get msLoansYearEnd;

  /// No description provided for @msLoansChartNote.
  ///
  /// In en, this message translates to:
  /// **'The drop in {year} is your {amount} extra payment.'**
  String msLoansChartNote(String year, String amount);

  /// No description provided for @msLoansIoBanner.
  ///
  /// In en, this message translates to:
  /// **'Interest only until {month}: {io} a month. Regular EMIs of {emi} start on {date}.'**
  String msLoansIoBanner(String month, String io, String emi, String date);

  /// No description provided for @msLoansExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'Extra payment'**
  String get msLoansExtraTitle;

  /// No description provided for @msLoansExtraQ.
  ///
  /// In en, this message translates to:
  /// **'Does this go toward principal?'**
  String get msLoansExtraQ;

  /// No description provided for @msLoansExtraYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get msLoansExtraYes;

  /// No description provided for @msLoansExtraNo.
  ///
  /// In en, this message translates to:
  /// **'No, it\'s a fee or charge'**
  String get msLoansExtraNo;

  /// No description provided for @msLoansReduceTenure.
  ///
  /// In en, this message translates to:
  /// **'Reduce tenure'**
  String get msLoansReduceTenure;

  /// No description provided for @msLoansReduceTenureSub.
  ///
  /// In en, this message translates to:
  /// **'Same EMI, loan ends sooner'**
  String get msLoansReduceTenureSub;

  /// No description provided for @msLoansReduceEmi.
  ///
  /// In en, this message translates to:
  /// **'Reduce EMI'**
  String get msLoansReduceEmi;

  /// No description provided for @msLoansReduceEmiSub.
  ///
  /// In en, this message translates to:
  /// **'Same end date, lower EMI'**
  String get msLoansReduceEmiSub;

  /// No description provided for @msLoansSavesMore.
  ///
  /// In en, this message translates to:
  /// **'Saves more interest'**
  String get msLoansSavesMore;

  /// No description provided for @msLoansExtraPreviewTenure.
  ///
  /// In en, this message translates to:
  /// **'Saves {amount} interest · ends {n} months earlier'**
  String msLoansExtraPreviewTenure(String amount, String n);

  /// No description provided for @msLoansExtraPreviewEmi.
  ///
  /// In en, this message translates to:
  /// **'Saves {amount} interest · EMI becomes {emi}'**
  String msLoansExtraPreviewEmi(String amount, String emi);

  /// No description provided for @msLoansPrepayCharge.
  ///
  /// In en, this message translates to:
  /// **'Prepayment charge · optional'**
  String get msLoansPrepayCharge;

  /// No description provided for @msLoansPrepayChargeHint.
  ///
  /// In en, this message translates to:
  /// **'Amount or %'**
  String get msLoansPrepayChargeHint;

  /// No description provided for @msLoansFeeNotice.
  ///
  /// In en, this message translates to:
  /// **'Recorded as an expense in Loan charges. What you owe stays {outstanding}.'**
  String msLoansFeeNotice(String outstanding);

  /// No description provided for @msLoansLoanCharges.
  ///
  /// In en, this message translates to:
  /// **'Loan charges'**
  String get msLoansLoanCharges;

  /// No description provided for @msLoansNoNumbersPreview.
  ///
  /// In en, this message translates to:
  /// **'Add the loan numbers to see what this saves.'**
  String get msLoansNoNumbersPreview;

  /// No description provided for @msLoansNewRate.
  ///
  /// In en, this message translates to:
  /// **'New rate'**
  String get msLoansNewRate;

  /// No description provided for @msLoansEffectiveFrom.
  ///
  /// In en, this message translates to:
  /// **'Effective from'**
  String get msLoansEffectiveFrom;

  /// No description provided for @msLoansThen.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get msLoansThen;

  /// No description provided for @msLoansAdjustEmi.
  ///
  /// In en, this message translates to:
  /// **'Adjust EMI'**
  String get msLoansAdjustEmi;

  /// No description provided for @msLoansAdjustTenure.
  ///
  /// In en, this message translates to:
  /// **'Adjust tenure'**
  String get msLoansAdjustTenure;

  /// No description provided for @msLoansRatePreviewEmi.
  ///
  /// In en, this message translates to:
  /// **'New EMI {emi} from {date}'**
  String msLoansRatePreviewEmi(String emi, String date);

  /// No description provided for @msLoansRatePreviewEmiSub.
  ///
  /// In en, this message translates to:
  /// **'Ends {month} as before · saves {amount} interest'**
  String msLoansRatePreviewEmiSub(String month, String amount);

  /// No description provided for @msLoansRatePreviewTenure.
  ///
  /// In en, this message translates to:
  /// **'EMI stays {emi} · ends {month}'**
  String msLoansRatePreviewTenure(String emi, String month);

  /// No description provided for @msLoansRatePreviewTenureSub.
  ///
  /// In en, this message translates to:
  /// **'{n} months earlier · saves {amount} interest'**
  String msLoansRatePreviewTenureSub(String n, String amount);

  /// No description provided for @msLoansRatePreviewTenureSubLater.
  ///
  /// In en, this message translates to:
  /// **'{n} months later · costs {amount} more interest'**
  String msLoansRatePreviewTenureSubLater(String n, String amount);

  /// No description provided for @msLoansFloatingHelp.
  ///
  /// In en, this message translates to:
  /// **'Floating-rate loans change with the lender\'s benchmark. Record each change here.'**
  String get msLoansFloatingHelp;

  /// No description provided for @msLoansPaidOff.
  ///
  /// In en, this message translates to:
  /// **'{name} is fully paid'**
  String msLoansPaidOff(String name);

  /// No description provided for @msLoansCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Close {name}?'**
  String msLoansCloseTitle(String name);

  /// No description provided for @msLoansCloseBody.
  ///
  /// In en, this message translates to:
  /// **'It moves to Closed. Its EMIs stop and its history stays.'**
  String get msLoansCloseBody;

  /// No description provided for @msLoansExtraName.
  ///
  /// In en, this message translates to:
  /// **'Extra payment · {name}'**
  String msLoansExtraName(String name);

  /// No description provided for @msLoansChargeName.
  ///
  /// In en, this message translates to:
  /// **'Loan charge · {name}'**
  String msLoansChargeName(String name);

  /// No description provided for @msLoansSaved.
  ///
  /// In en, this message translates to:
  /// **'Loan saved'**
  String get msLoansSaved;

  /// No description provided for @msLoansRateSaved.
  ///
  /// In en, this message translates to:
  /// **'Rate change saved'**
  String get msLoansRateSaved;

  /// No description provided for @msLoansExtraSaved.
  ///
  /// In en, this message translates to:
  /// **'Extra payment recorded'**
  String get msLoansExtraSaved;

  /// No description provided for @msInvPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Portfolio value'**
  String get msInvPortfolio;

  /// No description provided for @msInvInvested.
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get msInvInvested;

  /// No description provided for @msInvGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get msInvGain;

  /// No description provided for @msInvXirr.
  ///
  /// In en, this message translates to:
  /// **'XIRR'**
  String get msInvXirr;

  /// No description provided for @msInvOverall.
  ///
  /// In en, this message translates to:
  /// **'{pct} overall'**
  String msInvOverall(String pct);

  /// No description provided for @msInvUpdateValues.
  ///
  /// In en, this message translates to:
  /// **'Update values'**
  String get msInvUpdateValues;

  /// No description provided for @msInvGroupMutualFunds.
  ///
  /// In en, this message translates to:
  /// **'Mutual funds'**
  String get msInvGroupMutualFunds;

  /// No description provided for @msInvGroupStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get msInvGroupStocks;

  /// No description provided for @msInvGroupGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get msInvGroupGold;

  /// No description provided for @msInvGroupCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get msInvGroupCrypto;

  /// No description provided for @msInvGroupFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed return'**
  String get msInvGroupFixed;

  /// No description provided for @msInvGroupOther.
  ///
  /// In en, this message translates to:
  /// **'Property and other'**
  String get msInvGroupOther;

  /// No description provided for @msInvStale.
  ///
  /// In en, this message translates to:
  /// **'Updated {n} days ago'**
  String msInvStale(String n);

  /// No description provided for @msInvUpdatedOn.
  ///
  /// In en, this message translates to:
  /// **'Updated {month}'**
  String msInvUpdatedOn(String month);

  /// No description provided for @msInvEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No investments yet'**
  String get msInvEmptyTitle;

  /// No description provided for @msInvEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a fund, stock, FD or anything else you own. Kuber shows what it\'s worth and how much you\'ve gained.'**
  String get msInvEmptyBody;

  /// No description provided for @msInvFab.
  ///
  /// In en, this message translates to:
  /// **'Add investment'**
  String get msInvFab;

  /// No description provided for @msInvAdd.
  ///
  /// In en, this message translates to:
  /// **'Add investment'**
  String get msInvAdd;

  /// No description provided for @msInvEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit investment'**
  String get msInvEdit;

  /// No description provided for @msInvSave.
  ///
  /// In en, this message translates to:
  /// **'Save investment'**
  String get msInvSave;

  /// No description provided for @msInvPickIntro.
  ///
  /// In en, this message translates to:
  /// **'What kind of investment is it? The form adapts to how its value changes.'**
  String get msInvPickIntro;

  /// No description provided for @msInvPickMarket.
  ///
  /// In en, this message translates to:
  /// **'Value changes with the market'**
  String get msInvPickMarket;

  /// No description provided for @msInvPickMarketSub.
  ///
  /// In en, this message translates to:
  /// **'You update the value now and then'**
  String get msInvPickMarketSub;

  /// No description provided for @msInvPickFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed return'**
  String get msInvPickFixed;

  /// No description provided for @msInvPickFixedSub.
  ///
  /// In en, this message translates to:
  /// **'Kuber calculates the value for you'**
  String get msInvPickFixedSub;

  /// No description provided for @msInvPickOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get msInvPickOther;

  /// No description provided for @msInvPickOtherSub.
  ///
  /// In en, this message translates to:
  /// **'You update the value rarely'**
  String get msInvPickOtherSub;

  /// No description provided for @msInvTypeMutualFund.
  ///
  /// In en, this message translates to:
  /// **'Mutual fund'**
  String get msInvTypeMutualFund;

  /// No description provided for @msInvTypeStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get msInvTypeStocks;

  /// No description provided for @msInvTypeEtf.
  ///
  /// In en, this message translates to:
  /// **'ETF'**
  String get msInvTypeEtf;

  /// No description provided for @msInvTypeGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get msInvTypeGold;

  /// No description provided for @msInvTypeCrypto.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get msInvTypeCrypto;

  /// No description provided for @msInvTypeFd.
  ///
  /// In en, this message translates to:
  /// **'Fixed deposit'**
  String get msInvTypeFd;

  /// No description provided for @msInvTypeRd.
  ///
  /// In en, this message translates to:
  /// **'Recurring deposit'**
  String get msInvTypeRd;

  /// No description provided for @msInvTypePpf.
  ///
  /// In en, this message translates to:
  /// **'PPF'**
  String get msInvTypePpf;

  /// No description provided for @msInvTypeBonds.
  ///
  /// In en, this message translates to:
  /// **'Bonds'**
  String get msInvTypeBonds;

  /// No description provided for @msInvTypeProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get msInvTypeProperty;

  /// No description provided for @msInvTypeCollectibles.
  ///
  /// In en, this message translates to:
  /// **'Collectibles'**
  String get msInvTypeCollectibles;

  /// No description provided for @msInvTypeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get msInvTypeCustom;

  /// No description provided for @msInvName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get msInvName;

  /// No description provided for @msInvHow.
  ///
  /// In en, this message translates to:
  /// **'How do you invest?'**
  String get msInvHow;

  /// No description provided for @msInvOneTime.
  ///
  /// In en, this message translates to:
  /// **'One time'**
  String get msInvOneTime;

  /// No description provided for @msInvSip.
  ///
  /// In en, this message translates to:
  /// **'SIP'**
  String get msInvSip;

  /// No description provided for @msInvAmountInvested.
  ///
  /// In en, this message translates to:
  /// **'Amount invested'**
  String get msInvAmountInvested;

  /// No description provided for @msInvCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get msInvCurrentValue;

  /// No description provided for @msInvUnits.
  ///
  /// In en, this message translates to:
  /// **'Units · optional'**
  String get msInvUnits;

  /// No description provided for @msInvUnitsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 612.4'**
  String get msInvUnitsHint;

  /// No description provided for @msInvSipAmount.
  ///
  /// In en, this message translates to:
  /// **'SIP amount'**
  String get msInvSipAmount;

  /// No description provided for @msInvFromAccount.
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get msInvFromAccount;

  /// No description provided for @msInvStepUp.
  ///
  /// In en, this message translates to:
  /// **'Yearly step-up'**
  String get msInvStepUp;

  /// No description provided for @msInvStepUpSwitch.
  ///
  /// In en, this message translates to:
  /// **'Increase every year'**
  String get msInvStepUpSwitch;

  /// No description provided for @msInvStepUpField.
  ///
  /// In en, this message translates to:
  /// **'Step-up'**
  String get msInvStepUpField;

  /// No description provided for @msInvStepUpNotice.
  ///
  /// In en, this message translates to:
  /// **'{a} now, {b} from {date1}, {c} from {date2}.'**
  String msInvStepUpNotice(
    String a,
    String b,
    String date1,
    String c,
    String date2,
  );

  /// No description provided for @msInvPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get msInvPrincipal;

  /// No description provided for @msInvInstallment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get msInvInstallment;

  /// No description provided for @msInvTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get msInvTerms;

  /// No description provided for @msInvRate.
  ///
  /// In en, this message translates to:
  /// **'Interest rate'**
  String get msInvRate;

  /// No description provided for @msInvStartDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get msInvStartDate;

  /// No description provided for @msInvTenure.
  ///
  /// In en, this message translates to:
  /// **'Tenure'**
  String get msInvTenure;

  /// No description provided for @msInvCompounding.
  ///
  /// In en, this message translates to:
  /// **'Compounding'**
  String get msInvCompounding;

  /// No description provided for @msInvCompMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get msInvCompMonthly;

  /// No description provided for @msInvCompQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get msInvCompQuarterly;

  /// No description provided for @msInvCompHalfYearly.
  ///
  /// In en, this message translates to:
  /// **'Half-yearly'**
  String get msInvCompHalfYearly;

  /// No description provided for @msInvCompYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get msInvCompYearly;

  /// No description provided for @msInvPayout.
  ///
  /// In en, this message translates to:
  /// **'Payout type'**
  String get msInvPayout;

  /// No description provided for @msInvPayCumulative.
  ///
  /// In en, this message translates to:
  /// **'Cumulative'**
  String get msInvPayCumulative;

  /// No description provided for @msInvPayMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get msInvPayMonthly;

  /// No description provided for @msInvPayQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get msInvPayQuarterly;

  /// No description provided for @msInvPayYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get msInvPayYearly;

  /// No description provided for @msInvAtMaturity.
  ///
  /// In en, this message translates to:
  /// **'At maturity'**
  String get msInvAtMaturity;

  /// No description provided for @msInvMaturityLine.
  ///
  /// In en, this message translates to:
  /// **'on {date} · interest {amount}'**
  String msInvMaturityLine(String date, String amount);

  /// No description provided for @msInvMaturityLineRd.
  ///
  /// In en, this message translates to:
  /// **'on {date} · you deposit {amount}'**
  String msInvMaturityLineRd(String date, String amount);

  /// No description provided for @msInvAutoValue.
  ///
  /// In en, this message translates to:
  /// **'Kuber calculates the value every day. You never need to update it.'**
  String get msInvAutoValue;

  /// No description provided for @msInvInvestedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Invested so far'**
  String get msInvInvestedSoFar;

  /// No description provided for @msInvUnrealized.
  ///
  /// In en, this message translates to:
  /// **'Unrealized'**
  String get msInvUnrealized;

  /// No description provided for @msInvRealized.
  ///
  /// In en, this message translates to:
  /// **'Realized gain'**
  String get msInvRealized;

  /// No description provided for @msInvWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Withdrawn'**
  String get msInvWithdrawn;

  /// No description provided for @msInvLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get msInvLastUpdated;

  /// No description provided for @msInvSipLine.
  ///
  /// In en, this message translates to:
  /// **'{amount} on the {ordinal}'**
  String msInvSipLine(String amount, String ordinal);

  /// No description provided for @msInvSipLineStep.
  ///
  /// In en, this message translates to:
  /// **'{amount} on the {ordinal} · +{pct} yearly'**
  String msInvSipLineStep(String amount, String ordinal, String pct);

  /// No description provided for @msInvUpdateValue.
  ///
  /// In en, this message translates to:
  /// **'Update value'**
  String get msInvUpdateValue;

  /// No description provided for @msInvAddMoney.
  ///
  /// In en, this message translates to:
  /// **'Add money'**
  String get msInvAddMoney;

  /// No description provided for @msInvWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get msInvWithdraw;

  /// No description provided for @msInvValueToday.
  ///
  /// In en, this message translates to:
  /// **'Value today'**
  String get msInvValueToday;

  /// No description provided for @msInvMatures.
  ///
  /// In en, this message translates to:
  /// **'Matures {date}'**
  String msInvMatures(String date);

  /// No description provided for @msInvWithdrawEarly.
  ///
  /// In en, this message translates to:
  /// **'Withdraw early'**
  String get msInvWithdrawEarly;

  /// No description provided for @msInvLegendValue.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get msInvLegendValue;

  /// No description provided for @msInvLegendInvested.
  ///
  /// In en, this message translates to:
  /// **'Amount invested'**
  String get msInvLegendInvested;

  /// No description provided for @msInvLegendGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get msInvLegendGain;

  /// No description provided for @msInvActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get msInvActivity;

  /// No description provided for @msInvActValue.
  ///
  /// In en, this message translates to:
  /// **'Value updated'**
  String get msInvActValue;

  /// No description provided for @msInvActSip.
  ///
  /// In en, this message translates to:
  /// **'SIP installment'**
  String get msInvActSip;

  /// No description provided for @msInvActTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top-up'**
  String get msInvActTopUp;

  /// No description provided for @msInvActWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get msInvActWithdrawal;

  /// No description provided for @msInvActOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening value'**
  String get msInvActOpening;

  /// No description provided for @msInvActInterest.
  ///
  /// In en, this message translates to:
  /// **'Interest added'**
  String get msInvActInterest;

  /// No description provided for @msInvActOpened.
  ///
  /// In en, this message translates to:
  /// **'Deposit opened'**
  String get msInvActOpened;

  /// No description provided for @msInvTransaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get msInvTransaction;

  /// No description provided for @msInvAddPast.
  ///
  /// In en, this message translates to:
  /// **'Add a value for a past date'**
  String get msInvAddPast;

  /// No description provided for @msInvAddPastTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a past value'**
  String get msInvAddPastTitle;

  /// No description provided for @msInvValueOnDate.
  ///
  /// In en, this message translates to:
  /// **'Value on that date'**
  String get msInvValueOnDate;

  /// No description provided for @msInvPastHelp.
  ///
  /// In en, this message translates to:
  /// **'Past values fill in the chart. They don\'t change the current value or any balance.'**
  String get msInvPastHelp;

  /// No description provided for @msInvInterestLocked.
  ///
  /// In en, this message translates to:
  /// **'Interest entries are calculated and can\'t be edited.'**
  String get msInvInterestLocked;

  /// No description provided for @msInvUpdSub.
  ///
  /// In en, this message translates to:
  /// **'{n} holdings · about 30 seconds'**
  String msInvUpdSub(String n);

  /// No description provided for @msInvUpdHelp.
  ///
  /// In en, this message translates to:
  /// **'Fixed deposits and PPF update themselves, so they aren\'t listed.'**
  String get msInvUpdHelp;

  /// No description provided for @msInvNewValue.
  ///
  /// In en, this message translates to:
  /// **'New value'**
  String get msInvNewValue;

  /// No description provided for @msInvSaveN.
  ///
  /// In en, this message translates to:
  /// **'Save {n} values'**
  String msInvSaveN(String n);

  /// No description provided for @msInvSaveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get msInvSaveEmpty;

  /// No description provided for @msInvSaved.
  ///
  /// In en, this message translates to:
  /// **'{n} values updated. Portfolio {amount}.'**
  String msInvSaved(String n, String amount);

  /// No description provided for @msInvWithdrawAll.
  ///
  /// In en, this message translates to:
  /// **'Withdraw everything'**
  String get msInvWithdrawAll;

  /// No description provided for @msInvValueLine.
  ///
  /// In en, this message translates to:
  /// **'Value {amount}'**
  String msInvValueLine(String amount);

  /// No description provided for @msInvRedeemed.
  ///
  /// In en, this message translates to:
  /// **'Amount redeemed'**
  String get msInvRedeemed;

  /// No description provided for @msInvExitLoad.
  ///
  /// In en, this message translates to:
  /// **'Exit load · optional'**
  String get msInvExitLoad;

  /// No description provided for @msInvTax.
  ///
  /// In en, this message translates to:
  /// **'Tax · optional'**
  String get msInvTax;

  /// No description provided for @msInvReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received'**
  String get msInvReceived;

  /// No description provided for @msInvToAccount.
  ///
  /// In en, this message translates to:
  /// **'To account'**
  String get msInvToAccount;

  /// No description provided for @msInvDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get msInvDate;

  /// No description provided for @msInvAfter.
  ///
  /// In en, this message translates to:
  /// **'After this withdrawal'**
  String get msInvAfter;

  /// No description provided for @msInvCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Close {name}?'**
  String msInvCloseTitle(String name);

  /// No description provided for @msInvCloseBody.
  ///
  /// In en, this message translates to:
  /// **'You received {amount}. Here\'s how it did.'**
  String msInvCloseBody(String amount);

  /// No description provided for @msInvCloseInvested.
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get msInvCloseInvested;

  /// No description provided for @msInvCloseReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get msInvCloseReceived;

  /// No description provided for @msInvCloseReturn.
  ///
  /// In en, this message translates to:
  /// **'Final return'**
  String get msInvCloseReturn;

  /// No description provided for @msInvCloseXirr.
  ///
  /// In en, this message translates to:
  /// **'XIRR'**
  String get msInvCloseXirr;

  /// No description provided for @msInvCloseHeld.
  ///
  /// In en, this message translates to:
  /// **'Held'**
  String get msInvCloseHeld;

  /// No description provided for @msInvHeldValue.
  ///
  /// In en, this message translates to:
  /// **'{n} months'**
  String msInvHeldValue(String n);

  /// No description provided for @msInvCloseHelp.
  ///
  /// In en, this message translates to:
  /// **'It moves to Closed. You can still open it and see its history.'**
  String get msInvCloseHelp;

  /// No description provided for @msInvCloseCta.
  ///
  /// In en, this message translates to:
  /// **'Close holding'**
  String get msInvCloseCta;

  /// No description provided for @msInvBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get msInvBack;

  /// No description provided for @msInvPenalty.
  ///
  /// In en, this message translates to:
  /// **'Penalty rate'**
  String get msInvPenalty;

  /// No description provided for @msInvPenaltySupport.
  ///
  /// In en, this message translates to:
  /// **'Your bank\'s penalty for withdrawing before maturity'**
  String get msInvPenaltySupport;

  /// No description provided for @msInvRateAfterPenalty.
  ///
  /// In en, this message translates to:
  /// **'Rate after penalty'**
  String get msInvRateAfterPenalty;

  /// No description provided for @msInvInterestEarned.
  ///
  /// In en, this message translates to:
  /// **'Interest earned'**
  String get msInvInterestEarned;

  /// No description provided for @msInvLessThanToday.
  ///
  /// In en, this message translates to:
  /// **'Less than value today'**
  String get msInvLessThanToday;

  /// No description provided for @msInvWithdrawClose.
  ///
  /// In en, this message translates to:
  /// **'Withdraw and close'**
  String get msInvWithdrawClose;

  /// No description provided for @msInvMatured.
  ///
  /// In en, this message translates to:
  /// **'Your FD matured: {amount}. Move it to {account}?'**
  String msInvMatured(String amount, String account);

  /// No description provided for @msInvMaturedSub.
  ///
  /// In en, this message translates to:
  /// **'{name} · matured {date}'**
  String msInvMaturedSub(String name, String date);

  /// No description provided for @msInvRenew.
  ///
  /// In en, this message translates to:
  /// **'Renew'**
  String get msInvRenew;

  /// No description provided for @msInvMove.
  ///
  /// In en, this message translates to:
  /// **'Move to {account}'**
  String msInvMove(String account);

  /// No description provided for @msInvNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Your FD matured: {amount}'**
  String msInvNotifTitle(String amount);

  /// No description provided for @msInvNotifBody.
  ///
  /// In en, this message translates to:
  /// **'Move it to {account}?'**
  String msInvNotifBody(String account);

  /// No description provided for @msInvNotifLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get msInvNotifLater;

  /// No description provided for @msInvWithdrawName.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal · {name}'**
  String msInvWithdrawName(String name);

  /// No description provided for @msInvMaturityName.
  ///
  /// In en, this message translates to:
  /// **'Maturity · {name}'**
  String msInvMaturityName(String name);

  /// No description provided for @msInvTopUpName.
  ///
  /// In en, this message translates to:
  /// **'Top-up · {name}'**
  String msInvTopUpName(String name);

  /// No description provided for @msInvValuesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Value updated'**
  String get msInvValuesUpdated;

  /// No description provided for @msInvClosedSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} moved to Closed'**
  String msInvClosedSnack(String name);

  /// No description provided for @msRecEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'Every month'**
  String get msRecEveryMonth;

  /// No description provided for @msRecOut.
  ///
  /// In en, this message translates to:
  /// **'out'**
  String get msRecOut;

  /// No description provided for @msRecIn.
  ///
  /// In en, this message translates to:
  /// **'in'**
  String get msRecIn;

  /// No description provided for @msRecBills.
  ///
  /// In en, this message translates to:
  /// **'Bills and subscriptions'**
  String get msRecBills;

  /// No description provided for @msRecEmis.
  ///
  /// In en, this message translates to:
  /// **'EMIs'**
  String get msRecEmis;

  /// No description provided for @msRecSips.
  ///
  /// In en, this message translates to:
  /// **'SIPs'**
  String get msRecSips;

  /// No description provided for @msRecIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get msRecIncome;

  /// No description provided for @msRecActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get msRecActive;

  /// No description provided for @msRecPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get msRecPaused;

  /// No description provided for @msRecProcessed.
  ///
  /// In en, this message translates to:
  /// **'Recently processed'**
  String get msRecProcessed;

  /// No description provided for @msRecEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get msRecEnded;

  /// No description provided for @msRecRowSub.
  ///
  /// In en, this message translates to:
  /// **'{interval} · next {date}'**
  String msRecRowSub(String interval, String date);

  /// No description provided for @msRecNextOnly.
  ///
  /// In en, this message translates to:
  /// **'next {date}'**
  String msRecNextOnly(String date);

  /// No description provided for @msRecDue.
  ///
  /// In en, this message translates to:
  /// **'{interval} · due today · {account}'**
  String msRecDue(String interval, String account);

  /// No description provided for @msRecPausedSince.
  ///
  /// In en, this message translates to:
  /// **'{interval} · paused since {month}'**
  String msRecPausedSince(String interval, String month);

  /// No description provided for @msRecViewHistory.
  ///
  /// In en, this message translates to:
  /// **'View in History'**
  String get msRecViewHistory;

  /// No description provided for @msRecEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing repeats yet'**
  String get msRecEmptyTitle;

  /// No description provided for @msRecEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add rent, bills, subscriptions or income that repeats. Loan EMIs and SIPs show up here on their own.'**
  String get msRecEmptyBody;

  /// No description provided for @msRecFab.
  ///
  /// In en, this message translates to:
  /// **'Add recurring'**
  String get msRecFab;

  /// No description provided for @msRecNew.
  ///
  /// In en, this message translates to:
  /// **'New recurring'**
  String get msRecNew;

  /// No description provided for @msRecEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit recurring'**
  String get msRecEdit;

  /// No description provided for @msRecExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get msRecExpense;

  /// No description provided for @msRecIncomeType.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get msRecIncomeType;

  /// No description provided for @msRecAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get msRecAmount;

  /// No description provided for @msRecName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get msRecName;

  /// No description provided for @msRecCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get msRecCategory;

  /// No description provided for @msRecAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get msRecAccount;

  /// No description provided for @msRecSkipNext.
  ///
  /// In en, this message translates to:
  /// **'Skip next · {date}'**
  String msRecSkipNext(String date);

  /// No description provided for @msRecSkipNextShort.
  ///
  /// In en, this message translates to:
  /// **'Skip next'**
  String get msRecSkipNextShort;

  /// No description provided for @msRecPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get msRecPause;

  /// No description provided for @msRecResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get msRecResume;

  /// No description provided for @msRecSave.
  ///
  /// In en, this message translates to:
  /// **'Save recurring'**
  String get msRecSave;

  /// No description provided for @msRecSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get msRecSaveChanges;

  /// No description provided for @msRecFutureTitle.
  ///
  /// In en, this message translates to:
  /// **'Apply changes to future occurrences only?'**
  String get msRecFutureTitle;

  /// No description provided for @msRecFutureBody.
  ///
  /// In en, this message translates to:
  /// **'{name} has run {n} times. Those transactions stay as they are. The new amount and schedule start from the next occurrence.'**
  String msRecFutureBody(String name, String n);

  /// No description provided for @msRecFutureCta.
  ///
  /// In en, this message translates to:
  /// **'Apply to future'**
  String get msRecFutureCta;

  /// No description provided for @msRecSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped {date}. Next on {date2}.'**
  String msRecSkipped(String date, String date2);

  /// No description provided for @msRecSkippedEnd.
  ///
  /// In en, this message translates to:
  /// **'Skipped {date}.'**
  String msRecSkippedEnd(String date);

  /// No description provided for @msRecUsually.
  ///
  /// In en, this message translates to:
  /// **'Usually'**
  String get msRecUsually;

  /// No description provided for @msRecLast12.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get msRecLast12;

  /// No description provided for @msRecMonthlyAvg.
  ///
  /// In en, this message translates to:
  /// **'Monthly avg'**
  String get msRecMonthlyAvg;

  /// No description provided for @msRecProcessedKv.
  ///
  /// In en, this message translates to:
  /// **'Processed'**
  String get msRecProcessedKv;

  /// No description provided for @msRecProcessedN.
  ///
  /// In en, this message translates to:
  /// **'{n} times'**
  String msRecProcessedN(String n);

  /// No description provided for @msRecMonthlyTotal.
  ///
  /// In en, this message translates to:
  /// **'Monthly total'**
  String get msRecMonthlyTotal;

  /// No description provided for @msRecAvgCaption.
  ///
  /// In en, this message translates to:
  /// **'last 12 months · avg {amount}'**
  String msRecAvgCaption(String amount);

  /// No description provided for @msRecSkippedRow.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get msRecSkippedRow;

  /// No description provided for @msRecRange12.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get msRecRange12;

  /// No description provided for @msRecRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get msRecRangeAll;

  /// No description provided for @msRecDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String msRecDeleteTitle(String name);

  /// No description provided for @msRecDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It stops repeating. Transactions it already added stay in History.'**
  String get msRecDeleteBody;

  /// No description provided for @msRecPausedSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} paused'**
  String msRecPausedSnack(String name);

  /// No description provided for @msRecResumedSnack.
  ///
  /// In en, this message translates to:
  /// **'{name} resumed. Next on {date}.'**
  String msRecResumedSnack(String name, String date);

  /// No description provided for @msRecSaved.
  ///
  /// In en, this message translates to:
  /// **'Recurring saved'**
  String get msRecSaved;

  /// No description provided for @msCalcSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get msCalcSave;

  /// No description provided for @msCalcAddLoan.
  ///
  /// In en, this message translates to:
  /// **'Add as loan'**
  String get msCalcAddLoan;

  /// No description provided for @msCalcStartSip.
  ///
  /// In en, this message translates to:
  /// **'Start this SIP'**
  String get msCalcStartSip;

  /// No description provided for @msCalcAddFd.
  ///
  /// In en, this message translates to:
  /// **'Add this FD'**
  String get msCalcAddFd;

  /// No description provided for @msCalcAddRd.
  ///
  /// In en, this message translates to:
  /// **'Add this RD'**
  String get msCalcAddRd;

  /// No description provided for @msCalcAddInvestments.
  ///
  /// In en, this message translates to:
  /// **'Add to investments'**
  String get msCalcAddInvestments;

  /// No description provided for @msCalcEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI calculator'**
  String get msCalcEmi;

  /// No description provided for @msCalcPrepay.
  ///
  /// In en, this message translates to:
  /// **'Loan Prepayment'**
  String get msCalcPrepay;

  /// No description provided for @msCalcSipAmount.
  ///
  /// In en, this message translates to:
  /// **'SIP Amount'**
  String get msCalcSipAmount;

  /// No description provided for @msCalcGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal Planner'**
  String get msCalcGoal;

  /// No description provided for @msCalcReturns.
  ///
  /// In en, this message translates to:
  /// **'Investment Returns'**
  String get msCalcReturns;

  /// No description provided for @msCalcInflation.
  ///
  /// In en, this message translates to:
  /// **'Inflation'**
  String get msCalcInflation;

  /// No description provided for @msCalcFdRd.
  ///
  /// In en, this message translates to:
  /// **'FD / RD'**
  String get msCalcFdRd;

  /// No description provided for @msCalcPpf.
  ///
  /// In en, this message translates to:
  /// **'PPF Calculator'**
  String get msCalcPpf;

  /// No description provided for @msTxnSourceAuto.
  ///
  /// In en, this message translates to:
  /// **'Recorded automatically'**
  String get msTxnSourceAuto;

  /// No description provided for @msTxnSourceSip.
  ///
  /// In en, this message translates to:
  /// **'SIP installment'**
  String get msTxnSourceSip;

  /// No description provided for @msTxnSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get msTxnSourceLabel;

  /// No description provided for @msTxnSplit.
  ///
  /// In en, this message translates to:
  /// **'EMI split'**
  String get msTxnSplit;

  /// No description provided for @msTxnDeletedLoan.
  ///
  /// In en, this message translates to:
  /// **'From a deleted loan'**
  String get msTxnDeletedLoan;

  /// No description provided for @msTxnDeletedInvestment.
  ///
  /// In en, this message translates to:
  /// **'From a deleted investment'**
  String get msTxnDeletedInvestment;

  /// No description provided for @msTxnDeletedRule.
  ///
  /// In en, this message translates to:
  /// **'From a deleted recurring rule'**
  String get msTxnDeletedRule;

  /// No description provided for @bgStepProcessing.
  ///
  /// In en, this message translates to:
  /// **'Adding {n} recurring transactions…'**
  String bgStepProcessing(String n);

  /// No description provided for @bgStepProcessingOne.
  ///
  /// In en, this message translates to:
  /// **'Adding 1 recurring transaction…'**
  String get bgStepProcessingOne;

  /// No description provided for @bgStepMaturity.
  ///
  /// In en, this message translates to:
  /// **'Checking deposits…'**
  String get bgStepMaturity;

  /// No description provided for @bgStepBackup.
  ///
  /// In en, this message translates to:
  /// **'Backing up…'**
  String get bgStepBackup;

  /// No description provided for @bgStepStarting.
  ///
  /// In en, this message translates to:
  /// **'Catching up…'**
  String get bgStepStarting;

  /// No description provided for @bgContinues.
  ///
  /// In en, this message translates to:
  /// **'Continues in the background'**
  String get bgContinues;

  /// No description provided for @bgResultRecurring.
  ///
  /// In en, this message translates to:
  /// **'{n} recurring added'**
  String bgResultRecurring(String n);

  /// No description provided for @bgResultRecurringOne.
  ///
  /// In en, this message translates to:
  /// **'1 recurring added'**
  String get bgResultRecurringOne;

  /// No description provided for @bgResultBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup done'**
  String get bgResultBackup;

  /// No description provided for @bgResultMatured.
  ///
  /// In en, this message translates to:
  /// **'{n} deposits matured'**
  String bgResultMatured(String n);

  /// No description provided for @bgFailBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get bgFailBackup;

  /// No description provided for @bgFailRecurring.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add {n} recurring transactions'**
  String bgFailRecurring(String n);

  /// No description provided for @bgFailRecurringOne.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add 1 recurring transaction'**
  String get bgFailRecurringOne;

  /// No description provided for @bgRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get bgRetry;

  /// No description provided for @bgView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get bgView;

  /// No description provided for @bgChannelName.
  ///
  /// In en, this message translates to:
  /// **'Background tasks'**
  String get bgChannelName;

  /// No description provided for @bgChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Recurring transactions, EMIs, SIPs and backups added in the background'**
  String get bgChannelDesc;

  /// No description provided for @bgNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Kuber is catching up'**
  String get bgNotifTitle;

  /// No description provided for @bgNotifFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'A background task failed'**
  String get bgNotifFailedTitle;

  /// No description provided for @numFormatAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get numFormatAutomatic;

  /// No description provided for @numFormatAutomaticSub.
  ///
  /// In en, this message translates to:
  /// **'Lakh for rupees, standard for other currencies'**
  String get numFormatAutomaticSub;

  /// No description provided for @showCurrencyCode.
  ///
  /// In en, this message translates to:
  /// **'Show currency code instead of symbol'**
  String get showCurrencyCode;

  /// No description provided for @showCurrencyCodeSub.
  ///
  /// In en, this message translates to:
  /// **'Useful when currencies share a symbol, like C\$ and A\$'**
  String get showCurrencyCodeSub;

  /// No description provided for @currencySuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get currencySuggested;

  /// No description provided for @currencyAll.
  ///
  /// In en, this message translates to:
  /// **'All currencies'**
  String get currencyAll;

  /// No description provided for @currencySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, code or country'**
  String get currencySearchHint;

  /// No description provided for @currencyNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No currency matches'**
  String get currencyNoMatch;

  /// No description provided for @converterUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{code} isn\'t in the converter. Its rates come from the European Central Bank list, which doesn\'t include it.'**
  String converterUnavailable(String code);

  /// No description provided for @msInfoReducingTitle.
  ///
  /// In en, this message translates to:
  /// **'Reducing balance'**
  String get msInfoReducingTitle;

  /// No description provided for @msInfoReducingLine.
  ///
  /// In en, this message translates to:
  /// **'Most bank loans. Interest is charged only on what you still owe, so each EMI pays off a little more principal than the last.'**
  String get msInfoReducingLine;

  /// No description provided for @msInfoReducingEx.
  ///
  /// In en, this message translates to:
  /// **'{p} at {r} for {y} years has an EMI of {emi}.'**
  String msInfoReducingEx(String p, String r, String y, String emi);

  /// No description provided for @msInfoReducingRow1.
  ///
  /// In en, this message translates to:
  /// **'Month 1 interest'**
  String get msInfoReducingRow1;

  /// No description provided for @msInfoReducingRow2.
  ///
  /// In en, this message translates to:
  /// **'Month 1 principal'**
  String get msInfoReducingRow2;

  /// No description provided for @msInfoReducingAfter.
  ///
  /// In en, this message translates to:
  /// **'By the end, almost all of the EMI is principal.'**
  String get msInfoReducingAfter;

  /// No description provided for @msInfoFlatTitle.
  ///
  /// In en, this message translates to:
  /// **'Flat rate'**
  String get msInfoFlatTitle;

  /// No description provided for @msInfoFlatLine.
  ///
  /// In en, this message translates to:
  /// **'Many car, personal and consumer loans. Interest is charged on the original amount for the whole tenure, even as you repay.'**
  String get msInfoFlatLine;

  /// No description provided for @msInfoFlatEx.
  ///
  /// In en, this message translates to:
  /// **'{p} at {r} flat for {y} years.'**
  String msInfoFlatEx(String p, String r, String y);

  /// No description provided for @msInfoFlatRow1.
  ///
  /// In en, this message translates to:
  /// **'Interest every year'**
  String get msInfoFlatRow1;

  /// No description provided for @msInfoFlatRow2.
  ///
  /// In en, this message translates to:
  /// **'Total interest'**
  String get msInfoFlatRow2;

  /// No description provided for @msInfoFlatRow3.
  ///
  /// In en, this message translates to:
  /// **'EMI'**
  String get msInfoFlatRow3;

  /// No description provided for @msInfoFlatAfter.
  ///
  /// In en, this message translates to:
  /// **'At {r} reducing balance, the same loan would cost {amount} in interest.'**
  String msInfoFlatAfter(String r, String amount);

  /// No description provided for @msInfoIoTitle.
  ///
  /// In en, this message translates to:
  /// **'With an interest-only period first'**
  String get msInfoIoTitle;

  /// No description provided for @msInfoIoLine.
  ///
  /// In en, this message translates to:
  /// **'Also called pre-EMI. For the first few months you pay only the interest. Regular EMIs start after that.'**
  String get msInfoIoLine;

  /// No description provided for @msInfoIoEx.
  ///
  /// In en, this message translates to:
  /// **'{p} at {r} with {n} interest-only months.'**
  String msInfoIoEx(String p, String r, String n);

  /// No description provided for @msInfoIoRow1.
  ///
  /// In en, this message translates to:
  /// **'Months 1 to {n}'**
  String msInfoIoRow1(String n);

  /// No description provided for @msInfoIoRow2.
  ///
  /// In en, this message translates to:
  /// **'Then, for {n} months'**
  String msInfoIoRow2(String n);

  /// No description provided for @msInfoIoRowValue.
  ///
  /// In en, this message translates to:
  /// **'{amount} a month'**
  String msInfoIoRowValue(String amount);

  /// No description provided for @msInfoIoAfter.
  ///
  /// In en, this message translates to:
  /// **'The interest-only months don\'t reduce what you owe.'**
  String get msInfoIoAfter;

  /// No description provided for @msInfoCalculatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculated fields'**
  String get msInfoCalculatedTitle;

  /// No description provided for @msInfoCalculatedLine.
  ///
  /// In en, this message translates to:
  /// **'Fill in any 3 of principal, rate, tenure and EMI. Kuber works out the 4th and marks it Calculated.'**
  String get msInfoCalculatedLine;

  /// No description provided for @msInfoCalculatedAfter.
  ///
  /// In en, this message translates to:
  /// **'Type over a calculated field to use your own figure. The field you filled in first then becomes the calculated one.'**
  String get msInfoCalculatedAfter;

  /// No description provided for @msInfoMismatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Why your EMI is different'**
  String get msInfoMismatchTitle;

  /// No description provided for @msInfoMismatchLine.
  ///
  /// In en, this message translates to:
  /// **'Banks often round the EMI, add loan insurance to it, or charge interest for the days before your first EMI. Kuber always uses the EMI you enter.'**
  String get msInfoMismatchLine;

  /// No description provided for @msInfoMismatchRow1.
  ///
  /// In en, this message translates to:
  /// **'Calculated EMI'**
  String get msInfoMismatchRow1;

  /// No description provided for @msInfoMismatchRow2.
  ///
  /// In en, this message translates to:
  /// **'Your EMI'**
  String get msInfoMismatchRow2;

  /// No description provided for @msInfoMismatchRow3.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get msInfoMismatchRow3;

  /// No description provided for @msInfoRun1Title.
  ///
  /// In en, this message translates to:
  /// **'I know the original loan details'**
  String get msInfoRun1Title;

  /// No description provided for @msInfoRun1Line.
  ///
  /// In en, this message translates to:
  /// **'Enter the loan as it was sanctioned. Kuber works out everything you\'ve paid until today.'**
  String get msInfoRun1Line;

  /// No description provided for @msInfoRun2Title.
  ///
  /// In en, this message translates to:
  /// **'I know what\'s outstanding today'**
  String get msInfoRun2Title;

  /// No description provided for @msInfoRun2Line.
  ///
  /// In en, this message translates to:
  /// **'Use the outstanding amount from your latest bank statement. Kuber works out how many EMIs are left.'**
  String get msInfoRun2Line;

  /// No description provided for @msInfoRun2After.
  ///
  /// In en, this message translates to:
  /// **'Past totals are optional. Add them if you want lifetime interest to be complete.'**
  String get msInfoRun2After;

  /// No description provided for @msInfoRun3Title.
  ///
  /// In en, this message translates to:
  /// **'Just track the EMI'**
  String get msInfoRun3Title;

  /// No description provided for @msInfoRun3Line.
  ///
  /// In en, this message translates to:
  /// **'Kuber records each EMI on its day without splitting it into principal and interest. You can add the loan numbers later.'**
  String get msInfoRun3Line;

  /// No description provided for @msInfoAdjustmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get msInfoAdjustmentTitle;

  /// No description provided for @msInfoAdjustmentLine.
  ///
  /// In en, this message translates to:
  /// **'When your figure is different from Kuber\'s, Kuber keeps yours and records the difference as an opening adjustment on the loan.'**
  String get msInfoAdjustmentLine;

  /// No description provided for @msInfoAdjustmentRow1.
  ///
  /// In en, this message translates to:
  /// **'Kuber calculated'**
  String get msInfoAdjustmentRow1;

  /// No description provided for @msInfoAdjustmentRow2.
  ///
  /// In en, this message translates to:
  /// **'You entered'**
  String get msInfoAdjustmentRow2;

  /// No description provided for @msInfoAdjustmentAfter.
  ///
  /// In en, this message translates to:
  /// **'Adjustments only change the loan. No account balance changes.'**
  String get msInfoAdjustmentAfter;

  /// No description provided for @msInfoInterestOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Count only interest as expense'**
  String get msInfoInterestOnlyTitle;

  /// No description provided for @msInfoInterestOnlyLine.
  ///
  /// In en, this message translates to:
  /// **'Only the interest part of each EMI counts as spending in Analytics and Budgets. The principal is counted as a transfer to this loan.'**
  String get msInfoInterestOnlyLine;

  /// No description provided for @msInfoInterestOnlyRow1.
  ///
  /// In en, this message translates to:
  /// **'Interest, counted as expense'**
  String get msInfoInterestOnlyRow1;

  /// No description provided for @msInfoInterestOnlyRow2.
  ///
  /// In en, this message translates to:
  /// **'Principal, counted as transfer'**
  String get msInfoInterestOnlyRow2;

  /// No description provided for @msInfoInterestOnlyAfter.
  ///
  /// In en, this message translates to:
  /// **'Your bank balance goes down by the full EMI either way. Changing this applies to future EMIs only.'**
  String get msInfoInterestOnlyAfter;

  /// No description provided for @msInfoTenureEmiTitle.
  ///
  /// In en, this message translates to:
  /// **'Reduce tenure or reduce EMI'**
  String get msInfoTenureEmiTitle;

  /// No description provided for @msInfoTenureEmiLine.
  ///
  /// In en, this message translates to:
  /// **'Reduce tenure keeps your EMI the same and ends the loan sooner. Reduce EMI keeps the end date and lowers each EMI. Reducing tenure saves more interest.'**
  String get msInfoTenureEmiLine;

  /// No description provided for @msInfoPrepayChargeTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepayment charge'**
  String get msInfoPrepayChargeTitle;

  /// No description provided for @msInfoPrepayChargeLine.
  ///
  /// In en, this message translates to:
  /// **'Some lenders charge a fee when you pay extra. Kuber records it as an expense. It doesn\'t reduce what you owe. Floating-rate home loans usually have none.'**
  String get msInfoPrepayChargeLine;

  /// No description provided for @msInfoPrepayRow1.
  ///
  /// In en, this message translates to:
  /// **'Goes to principal'**
  String get msInfoPrepayRow1;

  /// No description provided for @msInfoPrepayRow2.
  ///
  /// In en, this message translates to:
  /// **'Charge, recorded as expense'**
  String get msInfoPrepayRow2;

  /// No description provided for @msInfoPrepayRow3.
  ///
  /// In en, this message translates to:
  /// **'Leaves your account'**
  String get msInfoPrepayRow3;

  /// No description provided for @msInfoFloatingTitle.
  ///
  /// In en, this message translates to:
  /// **'Floating rate'**
  String get msInfoFloatingTitle;

  /// No description provided for @msInfoFloatingLine.
  ///
  /// In en, this message translates to:
  /// **'A floating rate moves with the lender\'s benchmark, so it can change during the loan. When your lender changes it, record it here so the schedule stays right.'**
  String get msInfoFloatingLine;

  /// No description provided for @msInfoXirrTitle.
  ///
  /// In en, this message translates to:
  /// **'XIRR'**
  String get msInfoXirrTitle;

  /// No description provided for @msInfoXirrLine.
  ///
  /// In en, this message translates to:
  /// **'Your yearly return, taking into account when each amount went in and came out. It lets you compare a SIP with an FD fairly.'**
  String get msInfoXirrLine;

  /// No description provided for @msInfoXirrEx.
  ///
  /// In en, this message translates to:
  /// **'{amount} every month for 3 years is {invested} invested. It\'s worth {value} today.'**
  String msInfoXirrEx(String amount, String invested, String value);

  /// No description provided for @msInfoXirrRow1.
  ///
  /// In en, this message translates to:
  /// **'Total gain'**
  String get msInfoXirrRow1;

  /// No description provided for @msInfoXirrRow2.
  ///
  /// In en, this message translates to:
  /// **'XIRR'**
  String get msInfoXirrRow2;

  /// No description provided for @msInfoXirrValue.
  ///
  /// In en, this message translates to:
  /// **'{pct} a year'**
  String msInfoXirrValue(String pct);

  /// No description provided for @msInfoRealizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unrealized and realized gain'**
  String get msInfoRealizedTitle;

  /// No description provided for @msInfoRealizedLine.
  ///
  /// In en, this message translates to:
  /// **'Unrealized gain is on paper: what you would gain if you sold everything today. Realized gain is what you actually made on money you\'ve already withdrawn.'**
  String get msInfoRealizedLine;

  /// No description provided for @msInfoProportionalTitle.
  ///
  /// In en, this message translates to:
  /// **'How withdrawals are counted'**
  String get msInfoProportionalTitle;

  /// No description provided for @msInfoProportionalLine.
  ///
  /// In en, this message translates to:
  /// **'When you withdraw part of a holding, the invested amount goes down in the same proportion as the value you took out.'**
  String get msInfoProportionalLine;

  /// No description provided for @msInfoProportionalEx.
  ///
  /// In en, this message translates to:
  /// **'Value {value} with {invested} invested. You withdraw {amount}, which is 20% of the value.'**
  String msInfoProportionalEx(String value, String invested, String amount);

  /// No description provided for @msInfoProportionalRow1.
  ///
  /// In en, this message translates to:
  /// **'Invested goes down by'**
  String get msInfoProportionalRow1;

  /// No description provided for @msInfoProportionalRow2.
  ///
  /// In en, this message translates to:
  /// **'Realized gain'**
  String get msInfoProportionalRow2;

  /// No description provided for @msInfoProportionalRow3.
  ///
  /// In en, this message translates to:
  /// **'Left invested'**
  String get msInfoProportionalRow3;

  /// No description provided for @msInfoStepupTitle.
  ///
  /// In en, this message translates to:
  /// **'Yearly step-up'**
  String get msInfoStepupTitle;

  /// No description provided for @msInfoStepupLine.
  ///
  /// In en, this message translates to:
  /// **'Your SIP grows by a fixed percentage or amount once a year, usually in line with your salary.'**
  String get msInfoStepupLine;

  /// No description provided for @msInfoStepupEx.
  ///
  /// In en, this message translates to:
  /// **'{amount} a month with a 10% step-up.'**
  String msInfoStepupEx(String amount);

  /// No description provided for @msInfoStepupRow.
  ///
  /// In en, this message translates to:
  /// **'Year {n}'**
  String msInfoStepupRow(String n);

  /// No description provided for @msInfoCompoundingTitle.
  ///
  /// In en, this message translates to:
  /// **'Compounding'**
  String get msInfoCompoundingTitle;

  /// No description provided for @msInfoCompoundingLine.
  ///
  /// In en, this message translates to:
  /// **'How often interest is added to your deposit so that it starts earning interest too. More often means a little more.'**
  String get msInfoCompoundingLine;

  /// No description provided for @msInfoCompoundingEx.
  ///
  /// In en, this message translates to:
  /// **'{amount} at 7% for 5 years.'**
  String msInfoCompoundingEx(String amount);

  /// No description provided for @msInfoPayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Payout type'**
  String get msInfoPayoutTitle;

  /// No description provided for @msInfoPayoutLine.
  ///
  /// In en, this message translates to:
  /// **'Cumulative adds the interest to the deposit and pays everything at maturity. Payout sends the interest to your bank account every month, quarter or year.'**
  String get msInfoPayoutLine;

  /// No description provided for @msInfoPayoutRow1.
  ///
  /// In en, this message translates to:
  /// **'Cumulative, at maturity'**
  String get msInfoPayoutRow1;

  /// No description provided for @msInfoPayoutRow2.
  ///
  /// In en, this message translates to:
  /// **'Quarterly payout'**
  String get msInfoPayoutRow2;

  /// No description provided for @msInfoPayoutRow2Value.
  ///
  /// In en, this message translates to:
  /// **'{amount} every quarter'**
  String msInfoPayoutRow2Value(String amount);

  /// No description provided for @msInfoPayoutRow3.
  ///
  /// In en, this message translates to:
  /// **'Quarterly payout, at maturity'**
  String get msInfoPayoutRow3;

  /// No description provided for @msInfoAccruedTitle.
  ///
  /// In en, this message translates to:
  /// **'Value today'**
  String get msInfoAccruedTitle;

  /// No description provided for @msInfoAccruedLine.
  ///
  /// In en, this message translates to:
  /// **'What a fixed deposit is worth today, including interest earned so far that hasn\'t been paid yet. Kuber works it out every day, so you never update it.'**
  String get msInfoAccruedLine;

  /// No description provided for @msInfoUpdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get msInfoUpdatedTitle;

  /// No description provided for @msInfoUpdatedLine.
  ///
  /// In en, this message translates to:
  /// **'Market prices change every day, but Kuber only knows the value you last entered. Values older than 30 days are marked so you know which ones to update.'**
  String get msInfoUpdatedLine;

  /// No description provided for @msInfoMonthlyTitle.
  ///
  /// In en, this message translates to:
  /// **'How the monthly amount works'**
  String get msInfoMonthlyTitle;

  /// No description provided for @msInfoMonthlyLine.
  ///
  /// In en, this message translates to:
  /// **'Anything that isn\'t monthly is converted to what it costs per month. Each item is counted once, even if it also appears in Loans or Investments.'**
  String get msInfoMonthlyLine;

  /// No description provided for @msInfoMonthlyRow1.
  ///
  /// In en, this message translates to:
  /// **'{amount} every year'**
  String msInfoMonthlyRow1(String amount);

  /// No description provided for @msInfoMonthlyRow2.
  ///
  /// In en, this message translates to:
  /// **'{amount} every 3 months'**
  String msInfoMonthlyRow2(String amount);

  /// No description provided for @msInfoMonthlyRow3.
  ///
  /// In en, this message translates to:
  /// **'{amount} every week'**
  String msInfoMonthlyRow3(String amount);

  /// No description provided for @msInfoMonthlyAfter.
  ///
  /// In en, this message translates to:
  /// **'Weeks use 52 weeks ÷ 12. Daily items use 30 days a month.'**
  String get msInfoMonthlyAfter;

  /// No description provided for @msRecUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get msRecUndo;

  /// No description provided for @msLoansFirstEmiDate.
  ///
  /// In en, this message translates to:
  /// **'First EMI date'**
  String get msLoansFirstEmiDate;

  /// No description provided for @msLoansNextEmiDate.
  ///
  /// In en, this message translates to:
  /// **'Next EMI date'**
  String get msLoansNextEmiDate;

  /// No description provided for @appDrawerSection.
  ///
  /// In en, this message translates to:
  /// **'App drawer'**
  String get appDrawerSection;

  /// No description provided for @appDrawerDescription.
  ///
  /// In en, this message translates to:
  /// **'Give Kuber Cards, Notes or Reminders their own icon in your phone\'s app list.'**
  String get appDrawerDescription;

  /// No description provided for @appDrawerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to app drawer'**
  String get appDrawerAdd;

  /// No description provided for @appDrawerRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from app drawer'**
  String get appDrawerRemove;

  /// No description provided for @appDrawerCards.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards'**
  String get appDrawerCards;

  /// No description provided for @appDrawerNotes.
  ///
  /// In en, this message translates to:
  /// **'Kuber Notes'**
  String get appDrawerNotes;

  /// No description provided for @appDrawerReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get appDrawerReminders;

  /// No description provided for @appDrawerAdded.
  ///
  /// In en, this message translates to:
  /// **'{name} added to your app drawer. It can take a moment to show up.'**
  String appDrawerAdded(String name);

  /// No description provided for @appDrawerRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from your app drawer'**
  String appDrawerRemoved(String name);

  /// No description provided for @appDrawerFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the app drawer. Try again.'**
  String get appDrawerFailed;

  /// No description provided for @msLoansChangeRateShort.
  ///
  /// In en, this message translates to:
  /// **'Change rate'**
  String get msLoansChangeRateShort;

  /// No description provided for @msLoansPageOf.
  ///
  /// In en, this message translates to:
  /// **'Year {n} of {total}'**
  String msLoansPageOf(String n, String total);

  /// No description provided for @msLoansPrevYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get msLoansPrevYear;

  /// No description provided for @msLoansNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get msLoansNextYear;

  /// No description provided for @msLoansRecordAutoHelpNoAccount.
  ///
  /// In en, this message translates to:
  /// **'On the EMI day, Kuber records the EMI from the account you pay from.'**
  String get msLoansRecordAutoHelpNoAccount;

  /// No description provided for @betaTag.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get betaTag;

  /// No description provided for @appDrawerCardsSub.
  ///
  /// In en, this message translates to:
  /// **'Add Kuber Cards to your app drawer'**
  String get appDrawerCardsSub;

  /// No description provided for @appDrawerNotesSub.
  ///
  /// In en, this message translates to:
  /// **'Add Kuber Notes to your app drawer'**
  String get appDrawerNotesSub;

  /// No description provided for @appDrawerRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'Add Reminders to your app drawer'**
  String get appDrawerRemindersSub;

  /// No description provided for @msLoansViewSchedule.
  ///
  /// In en, this message translates to:
  /// **'View EMI schedule'**
  String get msLoansViewSchedule;

  /// No description provided for @msLoansExtraChoose.
  ///
  /// In en, this message translates to:
  /// **'What should change?'**
  String get msLoansExtraChoose;

  /// No description provided for @msLoansExtraHelp.
  ///
  /// In en, this message translates to:
  /// **'Paying extra lowers what you owe, so you pay less interest from now on. Pick how you want that saving.'**
  String get msLoansExtraHelp;

  /// No description provided for @msLoansReduceTenureHow.
  ///
  /// In en, this message translates to:
  /// **'Keep paying {emi} a month. The loan ends sooner.'**
  String msLoansReduceTenureHow(String emi);

  /// No description provided for @msLoansReduceEmiHow.
  ///
  /// In en, this message translates to:
  /// **'Keep the same end date. Each EMI gets smaller.'**
  String get msLoansReduceEmiHow;

  /// No description provided for @msLoansReduceTenureResult.
  ///
  /// In en, this message translates to:
  /// **'EMI stays {emi} · ends {month}, {n} months sooner'**
  String msLoansReduceTenureResult(String emi, String month, String n);

  /// No description provided for @msLoansReduceEmiResult.
  ///
  /// In en, this message translates to:
  /// **'Ends {month} as now · EMI becomes {emi}'**
  String msLoansReduceEmiResult(String month, String emi);

  /// Row that opens the official Kuber Telegram channel (About and Feedback).
  ///
  /// In en, this message translates to:
  /// **'Join the Kuber community'**
  String get communityTelegramTitle;

  /// Subtitle under the Telegram community row.
  ///
  /// In en, this message translates to:
  /// **'Official Telegram channel for news, tips and help'**
  String get communityTelegramSubtitle;

  /// No description provided for @ueTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get ueTitle;

  /// No description provided for @ueViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get ueViewList;

  /// No description provided for @ueViewCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get ueViewCalendar;

  /// No description provided for @ueFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get ueFilter;

  /// No description provided for @ueFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Applies to List and Calendar.'**
  String get ueFilterHint;

  /// No description provided for @ueFilterShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get ueFilterShow;

  /// No description provided for @ueFilterType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ueFilterType;

  /// No description provided for @ueFilterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get ueFilterReset;

  /// No description provided for @ueA11yFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter, {count} applied'**
  String ueA11yFilter(int count);

  /// No description provided for @ueRange7.
  ///
  /// In en, this message translates to:
  /// **'Next 7 days'**
  String get ueRange7;

  /// No description provided for @ueRange30.
  ///
  /// In en, this message translates to:
  /// **'Next 30 days'**
  String get ueRange30;

  /// No description provided for @ueRange90.
  ///
  /// In en, this message translates to:
  /// **'Next 90 days'**
  String get ueRange90;

  /// No description provided for @ueTypeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ueTypeAll;

  /// No description provided for @ueTypeReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get ueTypeReminders;

  /// No description provided for @ueTypeEmis.
  ///
  /// In en, this message translates to:
  /// **'EMIs'**
  String get ueTypeEmis;

  /// No description provided for @ueTypeSips.
  ///
  /// In en, this message translates to:
  /// **'SIPs'**
  String get ueTypeSips;

  /// No description provided for @ueTypeRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get ueTypeRecurring;

  /// No description provided for @ueTypeLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get ueTypeLedger;

  /// No description provided for @uePillReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get uePillReminder;

  /// No description provided for @uePillEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI'**
  String get uePillEmi;

  /// No description provided for @uePillSip.
  ///
  /// In en, this message translates to:
  /// **'SIP'**
  String get uePillSip;

  /// No description provided for @uePillFd.
  ///
  /// In en, this message translates to:
  /// **'FD'**
  String get uePillFd;

  /// No description provided for @uePillRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get uePillRecurring;

  /// No description provided for @uePillLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get uePillLedger;

  /// No description provided for @uePillCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get uePillCard;

  /// No description provided for @ueEmptyList.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events in the next {days} days'**
  String ueEmptyList(int days);

  /// No description provided for @ueEmptyListHint.
  ///
  /// In en, this message translates to:
  /// **'Reminders, EMIs, SIPs, recurring and ledger dates show up here.'**
  String get ueEmptyListHint;

  /// No description provided for @ueOutAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} out'**
  String ueOutAmount(String amount);

  /// No description provided for @ueInAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} in'**
  String ueInAmount(String amount);

  /// No description provided for @ueCardBills.
  ///
  /// In en, this message translates to:
  /// **'Card bills {amount}'**
  String ueCardBills(String amount);

  /// No description provided for @ueDayToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String ueDayToday(String date);

  /// No description provided for @ueCardNote.
  ///
  /// In en, this message translates to:
  /// **'Card bills are not in the total. That spending was recorded when you used the card.'**
  String get ueCardNote;

  /// No description provided for @ueEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled for this day'**
  String get ueEmptyDay;

  /// No description provided for @ueEmptyMonth.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled this month'**
  String get ueEmptyMonth;

  /// No description provided for @ueStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get ueStatusUpcoming;

  /// No description provided for @ueStatusConfirm.
  ///
  /// In en, this message translates to:
  /// **'Needs confirmation'**
  String get ueStatusConfirm;

  /// No description provided for @ueStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ueStatusDone;

  /// No description provided for @ueStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get ueStatusSkipped;

  /// No description provided for @ueStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get ueStatusOverdue;

  /// No description provided for @ueLegendTitle.
  ///
  /// In en, this message translates to:
  /// **'About the calendar'**
  String get ueLegendTitle;

  /// No description provided for @ueLegendIntro.
  ///
  /// In en, this message translates to:
  /// **'Each dot is one event. Up to 3 dots show, then a count.'**
  String get ueLegendIntro;

  /// No description provided for @ueLegendReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get ueLegendReminders;

  /// No description provided for @ueLegendEmis.
  ///
  /// In en, this message translates to:
  /// **'EMIs'**
  String get ueLegendEmis;

  /// No description provided for @ueLegendSips.
  ///
  /// In en, this message translates to:
  /// **'SIPs and FDs'**
  String get ueLegendSips;

  /// No description provided for @ueLegendRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get ueLegendRecurring;

  /// No description provided for @ueLegendLedger.
  ///
  /// In en, this message translates to:
  /// **'Lent and borrowed'**
  String get ueLegendLedger;

  /// No description provided for @ueLegendCards.
  ///
  /// In en, this message translates to:
  /// **'Credit cards'**
  String get ueLegendCards;

  /// No description provided for @ueLegendDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get ueLegendDays;

  /// No description provided for @ueLegendToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get ueLegendToday;

  /// No description provided for @ueLegendSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get ueLegendSelected;

  /// No description provided for @ueLegendOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get ueLegendOverdue;

  /// No description provided for @ueLegendSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get ueLegendSkipped;

  /// No description provided for @ueLegendOtherMonth.
  ///
  /// In en, this message translates to:
  /// **'Other month'**
  String get ueLegendOtherMonth;

  /// No description provided for @ueLegendTotals.
  ///
  /// In en, this message translates to:
  /// **'Out and in add up the month, without skipped items and reminders that have no amount. Card bills are shown on their own, because that spending was recorded when you used the card.'**
  String get ueLegendTotals;

  /// No description provided for @ueA11yToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String ueA11yToday(String date);

  /// No description provided for @ueA11ySelected.
  ///
  /// In en, this message translates to:
  /// **'selected'**
  String get ueA11ySelected;

  /// No description provided for @ueA11yEvents.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no events} =1{1 event} other{{count} events}}'**
  String ueA11yEvents(int count);

  /// No description provided for @ueA11yDue.
  ///
  /// In en, this message translates to:
  /// **'{amount} due'**
  String ueA11yDue(String amount);

  /// No description provided for @ueA11yCardBill.
  ///
  /// In en, this message translates to:
  /// **'card bill {amount}'**
  String ueA11yCardBill(String amount);

  /// No description provided for @ueA11yOverdue.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String ueA11yOverdue(int count);

  /// No description provided for @ueA11yConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count} needs confirmation'**
  String ueA11yConfirm(int count);

  /// No description provided for @ueA11yHidden.
  ///
  /// In en, this message translates to:
  /// **'amounts hidden'**
  String get ueA11yHidden;

  /// No description provided for @ueA11yOtherMonthNext.
  ///
  /// In en, this message translates to:
  /// **'{date}, next month'**
  String ueA11yOtherMonthNext(String date);

  /// No description provided for @ueA11yOtherMonthPrev.
  ///
  /// In en, this message translates to:
  /// **'{date}, previous month'**
  String ueA11yOtherMonthPrev(String date);

  /// No description provided for @ueA11yPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month, {month}'**
  String ueA11yPrevMonth(String month);

  /// No description provided for @ueA11yNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month, {month}'**
  String ueA11yNextMonth(String month);

  /// No description provided for @ueA11yWeekCollapsed.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}, collapsed. Double tap to show the month.'**
  String ueA11yWeekCollapsed(String date);

  /// No description provided for @ueA11yHandle.
  ///
  /// In en, this message translates to:
  /// **'Show the whole month'**
  String get ueA11yHandle;

  /// Switch title. UK spelling, matches "Dynamic colour".
  ///
  /// In en, this message translates to:
  /// **'Expressive colours'**
  String get themeExpressiveTitle;

  /// Switch subtitle. Always shown.
  ///
  /// In en, this message translates to:
  /// **'Tint backgrounds with your theme colour'**
  String get themeExpressiveSubtitle;

  /// Switch title. Replaces "True black (AMOLED)".
  ///
  /// In en, this message translates to:
  /// **'Pure black'**
  String get themePureBlackTitle;

  /// Switch subtitle. Always shown.
  ///
  /// In en, this message translates to:
  /// **'Black background in dark mode. Saves battery on OLED screens.'**
  String get themePureBlackSubtitle;

  /// TalkBack label for the disabled switch in Light mode.
  ///
  /// In en, this message translates to:
  /// **'Pure black. Off. Works in dark mode.'**
  String get themePureBlackDisabledA11y;

  /// No description provided for @msLoansReopen.
  ///
  /// In en, this message translates to:
  /// **'Re-open loan'**
  String get msLoansReopen;

  /// No description provided for @msLoansReopenTitle.
  ///
  /// In en, this message translates to:
  /// **'Re-open {name}?'**
  String msLoansReopenTitle(String name);

  /// No description provided for @msLoansReopenBody.
  ///
  /// In en, this message translates to:
  /// **'Its EMIs start again from the next due date. Nothing is added for the time it was closed.'**
  String get msLoansReopenBody;

  /// No description provided for @msLoansUpdateOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Update outstanding'**
  String get msLoansUpdateOutstanding;

  /// No description provided for @msLoansOutstandingPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Outstanding principal'**
  String get msLoansOutstandingPrincipal;

  /// No description provided for @msLoansAsOn.
  ///
  /// In en, this message translates to:
  /// **'As on'**
  String get msLoansAsOn;

  /// No description provided for @msLoansAdjReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get msLoansAdjReason;

  /// No description provided for @msLoansAdjMatchBank.
  ///
  /// In en, this message translates to:
  /// **'Match bank statement'**
  String get msLoansAdjMatchBank;

  /// No description provided for @msLoansAdjMatchBankSub.
  ///
  /// In en, this message translates to:
  /// **'Your bank shows a different amount owed.'**
  String get msLoansAdjMatchBankSub;

  /// No description provided for @msLoansAdjInterestAdded.
  ///
  /// In en, this message translates to:
  /// **'Unpaid interest added to loan'**
  String get msLoansAdjInterestAdded;

  /// No description provided for @msLoansAdjInterestAddedSub.
  ///
  /// In en, this message translates to:
  /// **'Your bank added interest to what you owe, like during a moratorium.'**
  String get msLoansAdjInterestAddedSub;

  /// No description provided for @msLoansKuberOutstandingOn.
  ///
  /// In en, this message translates to:
  /// **'Kuber\'s outstanding on {date}'**
  String msLoansKuberOutstandingOn(String date);

  /// No description provided for @msLoansAdjDifference.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get msLoansAdjDifference;

  /// No description provided for @msLoansKeepEmiChangeEnd.
  ///
  /// In en, this message translates to:
  /// **'Keep EMI, change end date'**
  String get msLoansKeepEmiChangeEnd;

  /// No description provided for @msLoansKeepEndChangeEmi.
  ///
  /// In en, this message translates to:
  /// **'Keep end date, change EMI'**
  String get msLoansKeepEndChangeEmi;

  /// No description provided for @msLoansKeepEmiResult.
  ///
  /// In en, this message translates to:
  /// **'EMI stays {emi} · ends {month}'**
  String msLoansKeepEmiResult(String emi, String month);

  /// No description provided for @msLoansKeepEndResult.
  ///
  /// In en, this message translates to:
  /// **'Ends {month} · EMI becomes {emi}'**
  String msLoansKeepEndResult(String month, String emi);

  /// No description provided for @msLoansRemainingInterest.
  ///
  /// In en, this message translates to:
  /// **'Remaining interest'**
  String get msLoansRemainingInterest;

  /// No description provided for @msLoansAdjErrNegative.
  ///
  /// In en, this message translates to:
  /// **'Outstanding can\'t be less than 0.'**
  String get msLoansAdjErrNegative;

  /// No description provided for @msLoansAdjZeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to pay?'**
  String get msLoansAdjZeroTitle;

  /// No description provided for @msLoansAdjZeroBody.
  ///
  /// In en, this message translates to:
  /// **'An outstanding of 0 means this loan is paid off. Mark it as closed?'**
  String get msLoansAdjZeroBody;

  /// No description provided for @msLoansAdjSaveOnly.
  ///
  /// In en, this message translates to:
  /// **'Just save'**
  String get msLoansAdjSaveOnly;

  /// No description provided for @msLoansAdjSaved.
  ///
  /// In en, this message translates to:
  /// **'Outstanding updated'**
  String get msLoansAdjSaved;

  /// No description provided for @msLoansEventAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Outstanding updated {amount} · {date}'**
  String msLoansEventAdjusted(String amount, String date);

  /// No description provided for @msLoansEventInterestAdded.
  ///
  /// In en, this message translates to:
  /// **'Interest added to loan {amount} · {date}'**
  String msLoansEventInterestAdded(String amount, String date);

  /// No description provided for @msLoansEventAdjSubTenure.
  ///
  /// In en, this message translates to:
  /// **'EMI unchanged, end date moves'**
  String get msLoansEventAdjSubTenure;

  /// No description provided for @msLoansEventAdjSubEmi.
  ///
  /// In en, this message translates to:
  /// **'End date unchanged, EMI changes'**
  String get msLoansEventAdjSubEmi;

  /// No description provided for @msLoansEventDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get msLoansEventDeleted;

  /// No description provided for @msLoansInterestAdded.
  ///
  /// In en, this message translates to:
  /// **'Interest added to loan'**
  String get msLoansInterestAdded;

  /// No description provided for @msLoansRecalcTitle.
  ///
  /// In en, this message translates to:
  /// **'Recalculate the split of {count} later EMIs you haven\'t edited?'**
  String msLoansRecalcTitle(int count);

  /// No description provided for @msLoansRecalcBody.
  ///
  /// In en, this message translates to:
  /// **'Interest in those EMIs is {before} now and {after} after recalculating. EMIs you edited stay as they are.'**
  String msLoansRecalcBody(String before, String after);

  /// No description provided for @msLoansRecalc.
  ///
  /// In en, this message translates to:
  /// **'Recalculate'**
  String get msLoansRecalc;

  /// No description provided for @msLoansKeepAsIs.
  ///
  /// In en, this message translates to:
  /// **'Keep as is'**
  String get msLoansKeepAsIs;

  /// No description provided for @msLoansRecalcDone.
  ///
  /// In en, this message translates to:
  /// **'Updated {count} EMIs'**
  String msLoansRecalcDone(int count);

  /// No description provided for @msLoansDeleteExtraTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this extra payment?'**
  String get msLoansDeleteExtraTitle;

  /// No description provided for @msLoansDeleteExtraBody.
  ///
  /// In en, this message translates to:
  /// **'Its transactions are deleted too, and the outstanding goes back up.'**
  String get msLoansDeleteExtraBody;

  /// No description provided for @msLoansDeleteAdjTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this update?'**
  String get msLoansDeleteAdjTitle;

  /// No description provided for @msLoansDeleteAdjBody.
  ///
  /// In en, this message translates to:
  /// **'The outstanding goes back to Kuber\'s figure.'**
  String get msLoansDeleteAdjBody;

  /// No description provided for @msTxnEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get msTxnEdited;

  /// No description provided for @msTxnSplitHelper.
  ///
  /// In en, this message translates to:
  /// **'Change these to match your bank. They always add up to the EMI.'**
  String get msTxnSplitHelper;

  /// No description provided for @msTxnSplitErr.
  ///
  /// In en, this message translates to:
  /// **'Principal and interest can\'t be less than 0.'**
  String get msTxnSplitErr;

  /// No description provided for @msInfoSplitEditedTitle.
  ///
  /// In en, this message translates to:
  /// **'Edited split'**
  String get msInfoSplitEditedTitle;

  /// No description provided for @msInfoSplitEditedLine.
  ///
  /// In en, this message translates to:
  /// **'You changed this split to match your bank. Kuber uses your figures for the outstanding amount and projects future EMIs from there.'**
  String get msInfoSplitEditedLine;

  /// No description provided for @msInfoAdjustBankLine.
  ///
  /// In en, this message translates to:
  /// **'Use this when your bank statement shows a different amount owed than Kuber. Kuber starts from your figure on that date.'**
  String get msInfoAdjustBankLine;

  /// No description provided for @msInfoAdjustInterestLine.
  ///
  /// In en, this message translates to:
  /// **'Some banks add interest you didn\'t pay, like during a moratorium or before EMIs start, to what you owe. It counts toward the loan\'s total interest. It is not spending, because no money left your account.'**
  String get msInfoAdjustInterestLine;

  /// No description provided for @msInfoRemainingLine.
  ///
  /// In en, this message translates to:
  /// **'Remaining interest depends on what you owe, the rate and your EMI, so Kuber calculates it. Update the outstanding amount or the rate instead.'**
  String get msInfoRemainingLine;

  /// No description provided for @msLoansPastEmis.
  ///
  /// In en, this message translates to:
  /// **'Add past EMIs as transactions'**
  String get msLoansPastEmis;

  /// No description provided for @msInfoPastEmisLine.
  ///
  /// In en, this message translates to:
  /// **'Kuber adds one EMI transaction for every month the loan has already run, with its principal and interest. Your account balance goes down by the total, like any payment. Leave it off to start from today without past transactions.'**
  String get msInfoPastEmisLine;

  /// No description provided for @msLoansPastEmisHelp.
  ///
  /// In en, this message translates to:
  /// **'Creates every EMI from the first EMI date until today as a transaction.'**
  String get msLoansPastEmisHelp;

  /// No description provided for @msLoansPastEmisPreview.
  ///
  /// In en, this message translates to:
  /// **'Adds {count} EMIs from {from} to {to} and lowers {account}\'s balance by {amount}.'**
  String msLoansPastEmisPreview(
    int count,
    String from,
    String to,
    String account,
    String amount,
  );

  /// No description provided for @msLoansPastEmisPreviewNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Adds {count} EMIs from {from} to {to}, {amount} in all.'**
  String msLoansPastEmisPreviewNoAccount(
    int count,
    String from,
    String to,
    String amount,
  );

  /// No description provided for @msLoansPastEmisRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the {count} past EMIs added by this switch?'**
  String msLoansPastEmisRemoveTitle(int count);

  /// No description provided for @msLoansPastEmisRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'EMIs you edited are kept. The account balance goes back up by the ones removed.'**
  String get msLoansPastEmisRemoveBody;

  /// No description provided for @msLoansKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get msLoansKeep;

  /// No description provided for @msLoansRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get msLoansRemove;

  /// No description provided for @msLoansPastEmisRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {removed} past EMIs. Kept {kept} you edited.'**
  String msLoansPastEmisRemoved(int removed, int kept);

  /// No description provided for @bgStepPastEmis.
  ///
  /// In en, this message translates to:
  /// **'Adding past EMIs…'**
  String get bgStepPastEmis;

  /// No description provided for @bgJobPercent.
  ///
  /// In en, this message translates to:
  /// **'{text} {percent}%'**
  String bgJobPercent(String text, int percent);

  /// No description provided for @bgJobsRunning.
  ///
  /// In en, this message translates to:
  /// **'{text} ({count} tasks)'**
  String bgJobsRunning(String text, int count);

  /// No description provided for @bgJobFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get bgJobFailed;

  /// No description provided for @bgDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get bgDetails;

  /// No description provided for @bgDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'What went wrong'**
  String get bgDetailsTitle;

  /// No description provided for @bgAddedOne.
  ///
  /// In en, this message translates to:
  /// **'Added 1 transaction'**
  String get bgAddedOne;

  /// No description provided for @bgAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {count} transactions'**
  String bgAdded(int count);

  /// No description provided for @bgBackupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get bgBackupSaved;

  /// No description provided for @accountTypeOverdraft.
  ///
  /// In en, this message translates to:
  /// **'Overdraft'**
  String get accountTypeOverdraft;

  /// No description provided for @accountOverdraftHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. HDFC overdraft'**
  String get accountOverdraftHint;

  /// No description provided for @accountOverdraftSub.
  ///
  /// In en, this message translates to:
  /// **'For money you owe, like an overdraft.'**
  String get accountOverdraftSub;

  /// No description provided for @accountOverdraftInfoLine.
  ///
  /// In en, this message translates to:
  /// **'Use this for money you owe, like an overdraft or a credit line. EMIs you track in Loans still come from the account you pick there.'**
  String get accountOverdraftInfoLine;

  /// No description provided for @accountAmountOwed.
  ///
  /// In en, this message translates to:
  /// **'Amount owed'**
  String get accountAmountOwed;

  /// No description provided for @accountLimitOptional.
  ///
  /// In en, this message translates to:
  /// **'Limit (optional)'**
  String get accountLimitOptional;

  /// No description provided for @accountAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available {amount}'**
  String accountAvailable(String amount);

  /// No description provided for @accountOwedLabel.
  ///
  /// In en, this message translates to:
  /// **'Owed'**
  String get accountOwedLabel;

  /// No description provided for @accountOverLimit.
  ///
  /// In en, this message translates to:
  /// **'This goes over the limit by {amount}.'**
  String accountOverLimit(String amount);

  /// No description provided for @smsTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Untracked today'**
  String get smsTodayLabel;

  /// No description provided for @smsTodaySpentLabel.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get smsTodaySpentLabel;

  /// No description provided for @smsTodayReceivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get smsTodayReceivedLabel;

  /// No description provided for @smsTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 SMS not added yet} other{{count} SMS not added yet}}'**
  String smsTodayCount(int count);

  /// No description provided for @smsTodayCountNoAmount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 SMS not added yet} other{{count} SMS not added yet}}, {missing, plural, =1{1 without an amount} other{{missing} without an amount}}'**
  String smsTodayCountNoAmount(int count, int missing);

  /// No description provided for @smsTodayCaughtTitle.
  ///
  /// In en, this message translates to:
  /// **'All caught up for today'**
  String get smsTodayCaughtTitle;

  /// No description provided for @smsTodayCaughtBody.
  ///
  /// In en, this message translates to:
  /// **'Every SMS today is sorted.'**
  String get smsTodayCaughtBody;

  /// No description provided for @smsTodayNoneBody.
  ///
  /// In en, this message translates to:
  /// **'No bank SMS today so far.'**
  String get smsTodayNoneBody;

  /// No description provided for @smsRowNoAmount.
  ///
  /// In en, this message translates to:
  /// **'No amount'**
  String get smsRowNoAmount;

  /// No description provided for @smsWidgetSpentUntracked.
  ///
  /// In en, this message translates to:
  /// **'{amount} spends untracked from SMS'**
  String smsWidgetSpentUntracked(String amount);

  /// No description provided for @smsWidgetCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 SMS from today not yet added} other{{count} SMS from today not yet added}}'**
  String smsWidgetCount(int count);

  /// No description provided for @smsMenuDismissAll.
  ///
  /// In en, this message translates to:
  /// **'Dismiss all'**
  String get smsMenuDismissAll;

  /// No description provided for @smsDismissAllTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Dismiss 1 message?} other{Dismiss all {count} messages?}}'**
  String smsDismissAllTitle(int count);

  /// No description provided for @smsDismissAllBody.
  ///
  /// In en, this message translates to:
  /// **'They will move to the Dismissed tab. You can still add them from there.'**
  String get smsDismissAllBody;

  /// No description provided for @smsDismissAllBodyOne.
  ///
  /// In en, this message translates to:
  /// **'It will move to the Dismissed tab. You can still add it from there.'**
  String get smsDismissAllBodyOne;

  /// No description provided for @smsDismissAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Dismiss} other{Dismiss all}}'**
  String smsDismissAllConfirm(int count);

  /// No description provided for @smsDismissedSnack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 message dismissed} other{{count} messages dismissed}}'**
  String smsDismissedSnack(int count);

  /// No description provided for @msLoansReceivedIn.
  ///
  /// In en, this message translates to:
  /// **'Loan amount received in'**
  String get msLoansReceivedIn;

  /// No description provided for @msLoansReceivedInHelp.
  ///
  /// In en, this message translates to:
  /// **'Pick the account the bank paid the loan into. Kuber adds it there without counting it as income.'**
  String get msLoansReceivedInHelp;

  /// No description provided for @msLoansNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get msLoansNotRecorded;

  /// No description provided for @msLoansInParts.
  ///
  /// In en, this message translates to:
  /// **'Loan released in parts?'**
  String get msLoansInParts;

  /// No description provided for @msLoansInPartsSub.
  ///
  /// In en, this message translates to:
  /// **'The bank pays it out in stages'**
  String get msLoansInPartsSub;

  /// No description provided for @msLoansSanctioned.
  ///
  /// In en, this message translates to:
  /// **'Sanctioned amount'**
  String get msLoansSanctioned;

  /// No description provided for @msLoansReleasedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Released so far'**
  String get msLoansReleasedSoFar;

  /// No description provided for @msLoansAddPart.
  ///
  /// In en, this message translates to:
  /// **'Add part'**
  String get msLoansAddPart;

  /// No description provided for @msLoansReceivedInShort.
  ///
  /// In en, this message translates to:
  /// **'Received in'**
  String get msLoansReceivedInShort;

  /// No description provided for @msLoansPartsHelp.
  ///
  /// In en, this message translates to:
  /// **'Home loans are often paid straight to the builder. Choose Not recorded if the money didn\'t reach you.'**
  String get msLoansPartsHelp;

  /// No description provided for @msLoansPartsSummary.
  ///
  /// In en, this message translates to:
  /// **'{released} of {sanctioned} released'**
  String msLoansPartsSummary(String released, String sanctioned);

  /// No description provided for @msLoansFullyReleased.
  ///
  /// In en, this message translates to:
  /// **'Fully released'**
  String get msLoansFullyReleased;

  /// No description provided for @msLoansErrOverSanctioned.
  ///
  /// In en, this message translates to:
  /// **'The total released can\'t be more than the sanctioned amount.'**
  String get msLoansErrOverSanctioned;

  /// No description provided for @msLoansErrPartDate.
  ///
  /// In en, this message translates to:
  /// **'A part\'s date can\'t be before the start date or in the future.'**
  String get msLoansErrPartDate;

  /// No description provided for @msLoansErrPartAmount.
  ///
  /// In en, this message translates to:
  /// **'Amounts must be above 0.'**
  String get msLoansErrPartAmount;

  /// No description provided for @msLoansStartDate.
  ///
  /// In en, this message translates to:
  /// **'Loan start date'**
  String get msLoansStartDate;

  /// No description provided for @msLoansPartTitle.
  ///
  /// In en, this message translates to:
  /// **'Part {number}'**
  String msLoansPartTitle(String number);

  /// No description provided for @msLoansDeletePartTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this part?'**
  String get msLoansDeletePartTitle;

  /// No description provided for @msLoansDeletePartBody.
  ///
  /// In en, this message translates to:
  /// **'It takes this amount off the loan.'**
  String get msLoansDeletePartBody;

  /// No description provided for @msLoansDeletePartTxnBody.
  ///
  /// In en, this message translates to:
  /// **'It takes this amount off the loan. It also has a transaction in your account. Delete that too?'**
  String get msLoansDeletePartTxnBody;

  /// No description provided for @msLoansKeepTxn.
  ///
  /// In en, this message translates to:
  /// **'Keep transaction'**
  String get msLoansKeepTxn;

  /// No description provided for @msLoansDeleteTxn.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get msLoansDeleteTxn;

  /// No description provided for @msLoansPartsOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep only the first part?'**
  String get msLoansPartsOffTitle;

  /// No description provided for @msLoansPartsOffBody.
  ///
  /// In en, this message translates to:
  /// **'The other parts and their transactions will be removed.'**
  String get msLoansPartsOffBody;

  /// No description provided for @msLoansPreEmiTitle.
  ///
  /// In en, this message translates to:
  /// **'Interest before EMIs start'**
  String get msLoansPreEmiTitle;

  /// No description provided for @msLoansPreEmiPay.
  ///
  /// In en, this message translates to:
  /// **'I pay it every month'**
  String get msLoansPreEmiPay;

  /// No description provided for @msLoansPreEmiPaySub.
  ///
  /// In en, this message translates to:
  /// **'Kuber records each month\'s interest from your EMI account.'**
  String get msLoansPreEmiPaySub;

  /// No description provided for @msLoansPreEmiAdd.
  ///
  /// In en, this message translates to:
  /// **'Bank adds it to the loan'**
  String get msLoansPreEmiAdd;

  /// No description provided for @msLoansPreEmiAddSub.
  ///
  /// In en, this message translates to:
  /// **'It joins what you owe. No money leaves any account.'**
  String get msLoansPreEmiAddSub;

  /// No description provided for @msLoansPreEmiDay.
  ///
  /// In en, this message translates to:
  /// **'Interest charged on day'**
  String get msLoansPreEmiDay;

  /// No description provided for @msLoansPreEmiDayHelp.
  ///
  /// In en, this message translates to:
  /// **'Usually your EMI day. Check your bank statement.'**
  String get msLoansPreEmiDayHelp;

  /// No description provided for @msLoansPreEmiAdded.
  ///
  /// In en, this message translates to:
  /// **'Interest added before EMIs'**
  String get msLoansPreEmiAdded;

  /// No description provided for @msLoansPreEmiNotice.
  ///
  /// In en, this message translates to:
  /// **'Kuber now calculates {amount}. Use this instead?'**
  String msLoansPreEmiNotice(String amount);

  /// No description provided for @msLoansUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get msLoansUse;

  /// No description provided for @msLoansKeepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get msLoansKeepMine;

  /// No description provided for @msLoansPreEmiPreview.
  ///
  /// In en, this message translates to:
  /// **'EMIs start on {amount} · ends {date} · total interest {interest}'**
  String msLoansPreEmiPreview(String amount, String date, String interest);

  /// No description provided for @msLoansAddToLoan.
  ///
  /// In en, this message translates to:
  /// **'Add to loan'**
  String get msLoansAddToLoan;

  /// No description provided for @msLoansWhatAdded.
  ///
  /// In en, this message translates to:
  /// **'What was added'**
  String get msLoansWhatAdded;

  /// No description provided for @msLoansAddReleased.
  ///
  /// In en, this message translates to:
  /// **'Money released'**
  String get msLoansAddReleased;

  /// No description provided for @msLoansAddReleasedSub.
  ///
  /// In en, this message translates to:
  /// **'A new part of the loan.'**
  String get msLoansAddReleasedSub;

  /// No description provided for @msLoansAddCharges.
  ///
  /// In en, this message translates to:
  /// **'Charges added'**
  String get msLoansAddCharges;

  /// No description provided for @msLoansAddChargesSub.
  ///
  /// In en, this message translates to:
  /// **'Insurance or fees the bank added to the loan.'**
  String get msLoansAddChargesSub;

  /// No description provided for @msLoansAddInterest.
  ///
  /// In en, this message translates to:
  /// **'Unpaid interest'**
  String get msLoansAddInterest;

  /// No description provided for @msLoansAddInterestSub.
  ///
  /// In en, this message translates to:
  /// **'Interest the bank added to what you owe.'**
  String get msLoansAddInterestSub;

  /// No description provided for @msLoansNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get msLoansNote;

  /// No description provided for @msLoansAddedSaved.
  ///
  /// In en, this message translates to:
  /// **'Added to the loan'**
  String get msLoansAddedSaved;

  /// No description provided for @msLoansAboveSanctioned.
  ///
  /// In en, this message translates to:
  /// **'This takes the loan above {amount}. Increase the sanctioned amount?'**
  String msLoansAboveSanctioned(String amount);

  /// No description provided for @msLoansIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get msLoansIncrease;

  /// No description provided for @msLoansEventReleased.
  ///
  /// In en, this message translates to:
  /// **'Released {amount} · {date}'**
  String msLoansEventReleased(String amount, String date);

  /// No description provided for @msLoansEventChargeAdded.
  ///
  /// In en, this message translates to:
  /// **'Charge added {amount} · {date}'**
  String msLoansEventChargeAdded(String amount, String date);

  /// No description provided for @msLoansEventUnpaidInterest.
  ///
  /// In en, this message translates to:
  /// **'Unpaid interest {amount} · {date}'**
  String msLoansEventUnpaidInterest(String amount, String date);

  /// No description provided for @msLoansReleasedOf.
  ///
  /// In en, this message translates to:
  /// **'Released {released} of {sanctioned}'**
  String msLoansReleasedOf(String released, String sanctioned);

  /// No description provided for @msLoansChargesAdded.
  ///
  /// In en, this message translates to:
  /// **'Charges added to loan'**
  String get msLoansChargesAdded;

  /// No description provided for @msLoansCycleAdded.
  ///
  /// In en, this message translates to:
  /// **'Interest added'**
  String get msLoansCycleAdded;

  /// No description provided for @msLoansCyclePaid.
  ///
  /// In en, this message translates to:
  /// **'Interest paid'**
  String get msLoansCyclePaid;

  /// No description provided for @msLoansPreEmiAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Matched to your figure {amount}'**
  String msLoansPreEmiAdjusted(String amount);

  /// No description provided for @msLoansPartDeleted.
  ///
  /// In en, this message translates to:
  /// **'Part deleted'**
  String get msLoansPartDeleted;

  /// No description provided for @msInfoPartsLine.
  ///
  /// In en, this message translates to:
  /// **'Some loans, like home loans for a house still being built, are paid out in parts. Interest is charged only on what has been released.'**
  String get msInfoPartsLine;

  /// No description provided for @msInfoReceivedInLine.
  ///
  /// In en, this message translates to:
  /// **'The account the loan money reached. Kuber adds it to that account\'s balance. It is never counted as income. Choose Not recorded if the bank paid someone else.'**
  String get msInfoReceivedInLine;

  /// No description provided for @msInfoPreEmiPayLine.
  ///
  /// In en, this message translates to:
  /// **'You pay the interest on what has been released each month until EMIs begin. Kuber records it from your EMI account as interest expense. This is the same as an interest-only period.'**
  String get msInfoPreEmiPayLine;

  /// No description provided for @msInfoPreEmiAddLine.
  ///
  /// In en, this message translates to:
  /// **'You pay nothing until EMIs begin. Each month\'s interest joins what you owe, and interest builds on it from then on. No money leaves any account, so it never appears in your spending.'**
  String get msInfoPreEmiAddLine;

  /// No description provided for @msInfoPreEmiCalcLine.
  ///
  /// In en, this message translates to:
  /// **'What the time before EMIs adds to the released amount: interest and charges added, minus any payments you made. Kuber works it out day by day at your rate over 365 days. Change it if your bank statement says something else, and your figure is used from the first EMI.'**
  String get msInfoPreEmiCalcLine;

  /// No description provided for @msInfoAddReleasedLine.
  ///
  /// In en, this message translates to:
  /// **'The bank paid out more of the loan. It joins what you owe, and interest builds on it from that date.'**
  String get msInfoAddReleasedLine;

  /// No description provided for @msInfoAddChargesLine.
  ///
  /// In en, this message translates to:
  /// **'Something the bank added to the loan, like insurance or a processing fee. Interest builds on it from that date. It isn\'t spending, because no money left any account.'**
  String get msInfoAddChargesLine;

  /// No description provided for @msInfoAddInterestLine.
  ///
  /// In en, this message translates to:
  /// **'Interest you didn\'t pay and the bank added to the loan, like during a moratorium. It raises what you owe and counts toward your total interest.'**
  String get msInfoAddInterestLine;

  /// No description provided for @msLoansKeepFirst.
  ///
  /// In en, this message translates to:
  /// **'Keep first part'**
  String get msLoansKeepFirst;

  /// No description provided for @cardBiometricOn.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock enabled for Kuber Cards.'**
  String get cardBiometricOn;

  /// No description provided for @cardBiometricOff.
  ///
  /// In en, this message translates to:
  /// **'Biometric unlock disabled for Kuber Cards.'**
  String get cardBiometricOff;

  /// No description provided for @cardBiometricUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint, face or screen lock is set up on this phone. Use your Kuber Cards PIN.'**
  String get cardBiometricUnavailable;

  /// No description provided for @cardBiometricUnlockFirst.
  ///
  /// In en, this message translates to:
  /// **'Unlock Kuber Cards with your PIN first, then turn this on.'**
  String get cardBiometricUnlockFirst;

  /// No description provided for @cardBiometricOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get cardBiometricOpen;

  /// No description provided for @cardBiometricFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not turn on biometric unlock.'**
  String get cardBiometricFailed;

  /// No description provided for @setCardsBiometric.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards biometric'**
  String get setCardsBiometric;

  /// No description provided for @setCardsBiometricSub.
  ///
  /// In en, this message translates to:
  /// **'Unlock your cards with fingerprint or face'**
  String get setCardsBiometricSub;

  /// No description provided for @setCardsPin.
  ///
  /// In en, this message translates to:
  /// **'Change Kuber Cards PIN'**
  String get setCardsPin;

  /// No description provided for @setCardsPinSub.
  ///
  /// In en, this message translates to:
  /// **'Update the PIN that unlocks your cards'**
  String get setCardsPinSub;

  /// No description provided for @setGroupLook.
  ///
  /// In en, this message translates to:
  /// **'Look and feel'**
  String get setGroupLook;

  /// No description provided for @setGroupPrefs.
  ///
  /// In en, this message translates to:
  /// **'App preferences'**
  String get setGroupPrefs;

  /// No description provided for @setGroupPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy and security'**
  String get setGroupPrivacy;

  /// No description provided for @setGroupData.
  ///
  /// In en, this message translates to:
  /// **'Data and backup'**
  String get setGroupData;

  /// No description provided for @setGroupActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get setGroupActivity;

  /// No description provided for @setGroupActivitySub.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events and your story archive'**
  String get setGroupActivitySub;

  /// No description provided for @setPrivacyLockOn.
  ///
  /// In en, this message translates to:
  /// **'App lock on'**
  String get setPrivacyLockOn;

  /// No description provided for @setPrivacyLockOff.
  ///
  /// In en, this message translates to:
  /// **'App lock off'**
  String get setPrivacyLockOff;

  /// No description provided for @setNotifAllowed.
  ///
  /// In en, this message translates to:
  /// **'Notifications are on'**
  String get setNotifAllowed;

  /// No description provided for @setNotifBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get setNotifBlocked;

  /// No description provided for @setNotifAllowedSub.
  ///
  /// In en, this message translates to:
  /// **'Kuber can send your reminders and alerts.'**
  String get setNotifAllowedSub;

  /// No description provided for @setNotifBlockedSub.
  ///
  /// In en, this message translates to:
  /// **'Reminders and alerts won\'t reach you. Tap to turn them on.'**
  String get setNotifBlockedSub;

  /// No description provided for @setNotifInbox.
  ///
  /// In en, this message translates to:
  /// **'Notification inbox'**
  String get setNotifInbox;

  /// No description provided for @setHomeScreenWidgets.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets'**
  String get setHomeScreenWidgets;

  /// No description provided for @setKwPro.
  ///
  /// In en, this message translates to:
  /// **'subscribe upgrade premium plan purchase redeem restore lifetime'**
  String get setKwPro;

  /// No description provided for @setKwName.
  ///
  /// In en, this message translates to:
  /// **'name profile me user'**
  String get setKwName;

  /// No description provided for @setKwTheme.
  ///
  /// In en, this message translates to:
  /// **'dark light colour color mode night black appearance amoled'**
  String get setKwTheme;

  /// No description provided for @setKwTextSize.
  ///
  /// In en, this message translates to:
  /// **'font text size bigger smaller large'**
  String get setKwTextSize;

  /// No description provided for @setKwBottomNav.
  ///
  /// In en, this message translates to:
  /// **'navigation tabs bar bottom'**
  String get setKwBottomNav;

  /// No description provided for @setKwMoreLayout.
  ///
  /// In en, this message translates to:
  /// **'more grid list classic modern layout'**
  String get setKwMoreLayout;

  /// No description provided for @setKwHomeWidgets.
  ///
  /// In en, this message translates to:
  /// **'home cards dashboard arrange order widgets'**
  String get setKwHomeWidgets;

  /// No description provided for @setKwAnalyticsWidgets.
  ///
  /// In en, this message translates to:
  /// **'analytics charts arrange order widgets'**
  String get setKwAnalyticsWidgets;

  /// No description provided for @setKwSuggestions.
  ///
  /// In en, this message translates to:
  /// **'tips suggestions home hints'**
  String get setKwSuggestions;

  /// No description provided for @setKwGetStarted.
  ///
  /// In en, this message translates to:
  /// **'get started setup checklist'**
  String get setKwGetStarted;

  /// No description provided for @setKwGallery.
  ///
  /// In en, this message translates to:
  /// **'launcher homescreen widget balance shortcut'**
  String get setKwGallery;

  /// No description provided for @setKwQuickActions.
  ///
  /// In en, this message translates to:
  /// **'long press shortcuts nav quick'**
  String get setKwQuickActions;

  /// No description provided for @setKwAddMenu.
  ///
  /// In en, this message translates to:
  /// **'plus button long press add shortcuts'**
  String get setKwAddMenu;

  /// No description provided for @setKwLanguage.
  ///
  /// In en, this message translates to:
  /// **'language hindi tamil translate locale'**
  String get setKwLanguage;

  /// No description provided for @setKwCurrency.
  ///
  /// In en, this message translates to:
  /// **'rupee dollar money symbol inr usd'**
  String get setKwCurrency;

  /// No description provided for @setKwNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'lakh crore million comma grouping digits'**
  String get setKwNumberFormat;

  /// No description provided for @setKwCurrencyCode.
  ///
  /// In en, this message translates to:
  /// **'inr usd code symbol'**
  String get setKwCurrencyCode;

  /// No description provided for @setKwDefaultAccount.
  ///
  /// In en, this message translates to:
  /// **'default bank wallet account'**
  String get setKwDefaultAccount;

  /// No description provided for @setKwSwipe.
  ///
  /// In en, this message translates to:
  /// **'swipe gesture tabs delete'**
  String get setKwSwipe;

  /// No description provided for @setKwPrivacyMode.
  ///
  /// In en, this message translates to:
  /// **'hide amounts blur privacy mask'**
  String get setKwPrivacyMode;

  /// No description provided for @setKwBiometric.
  ///
  /// In en, this message translates to:
  /// **'lock fingerprint face unlock security app lock password'**
  String get setKwBiometric;

  /// No description provided for @setKwNotesBiometric.
  ///
  /// In en, this message translates to:
  /// **'notes lock fingerprint'**
  String get setKwNotesBiometric;

  /// No description provided for @setKwCardsBiometric.
  ///
  /// In en, this message translates to:
  /// **'cards vault lock fingerprint face'**
  String get setKwCardsBiometric;

  /// No description provided for @setKwCardsPin.
  ///
  /// In en, this message translates to:
  /// **'cards vault pin password'**
  String get setKwCardsPin;

  /// No description provided for @setKwDrawer.
  ///
  /// In en, this message translates to:
  /// **'launcher icon app list drawer'**
  String get setKwDrawer;

  /// No description provided for @setKwNotifications.
  ///
  /// In en, this message translates to:
  /// **'alerts reminders permission allow push inbox'**
  String get setKwNotifications;

  /// No description provided for @setKwUpcoming.
  ///
  /// In en, this message translates to:
  /// **'calendar due bills upcoming events'**
  String get setKwUpcoming;

  /// No description provided for @setKwStories.
  ///
  /// In en, this message translates to:
  /// **'stories recap archive money wrapped'**
  String get setKwStories;

  /// No description provided for @setKwExport.
  ///
  /// In en, this message translates to:
  /// **'export csv pdf download share'**
  String get setKwExport;

  /// No description provided for @setKwImport.
  ///
  /// In en, this message translates to:
  /// **'import csv restore backup upload'**
  String get setKwImport;

  /// No description provided for @setKwBackup.
  ///
  /// In en, this message translates to:
  /// **'backup automatic drive save restore'**
  String get setKwBackup;

  /// No description provided for @setKwClear.
  ///
  /// In en, this message translates to:
  /// **'delete reset erase wipe clear'**
  String get setKwClear;

  /// No description provided for @setKwTutorial.
  ///
  /// In en, this message translates to:
  /// **'tutorial help guide walkthrough learn'**
  String get setKwTutorial;

  /// No description provided for @setKwAbout.
  ///
  /// In en, this message translates to:
  /// **'about version licence contact privacy policy'**
  String get setKwAbout;

  /// No description provided for @obStartRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore from backup'**
  String get obStartRestore;

  /// No description provided for @obStartRestoreSub.
  ///
  /// In en, this message translates to:
  /// **'Bring back your data from a Kuber backup'**
  String get obStartRestoreSub;

  /// No description provided for @obStartCsv.
  ///
  /// In en, this message translates to:
  /// **'Import from CSV'**
  String get obStartCsv;

  /// No description provided for @obStartCsvSub.
  ///
  /// In en, this message translates to:
  /// **'Move in from another app or a spreadsheet'**
  String get obStartCsvSub;

  /// No description provided for @obStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get obStartFresh;

  /// No description provided for @obRestoreCancelled.
  ///
  /// In en, this message translates to:
  /// **'Restore cancelled. Nothing changed.'**
  String get obRestoreCancelled;

  /// No description provided for @obImportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Import cancelled. Nothing changed.'**
  String get obImportCancelled;

  /// No description provided for @obNotifTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay on top of your money'**
  String get obNotifTitle;

  /// No description provided for @obNotifReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders you set'**
  String get obNotifReminders;

  /// No description provided for @obNotifCards.
  ///
  /// In en, this message translates to:
  /// **'Credit card bills and due dates'**
  String get obNotifCards;

  /// No description provided for @obNotifBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budget alerts when you near a limit'**
  String get obNotifBudgets;

  /// No description provided for @obNotifRecorded.
  ///
  /// In en, this message translates to:
  /// **'EMIs and recurring payments as they\'re recorded'**
  String get obNotifRecorded;

  /// No description provided for @obNotifBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic backup problems'**
  String get obNotifBackup;

  /// No description provided for @obNotifPromise.
  ///
  /// In en, this message translates to:
  /// **'Kuber never sends promotional notifications. Only reminders and alerts that matter to you.'**
  String get obNotifPromise;

  /// No description provided for @obNotifAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get obNotifAllow;

  /// No description provided for @obNotifAllowShort.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get obNotifAllowShort;

  /// No description provided for @obNotifLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get obNotifLater;

  /// No description provided for @obTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data lives on this phone'**
  String get obTermsTitle;

  /// No description provided for @obTermsBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber has no servers and no account. What you add never leaves your phone, so nobody else can recover it for you. Back up often to keep it safe.'**
  String get obTermsBody;

  /// No description provided for @obTermsCheck1.
  ///
  /// In en, this message translates to:
  /// **'I\'ll back up my data regularly, so I don\'t lose it if my phone is lost, reset, or Kuber is uninstalled.'**
  String get obTermsCheck1;

  /// No description provided for @obTermsCheck2.
  ///
  /// In en, this message translates to:
  /// **'I understand the developer can\'t recover lost data, and that backups and restores are my responsibility.'**
  String get obTermsCheck2;

  /// No description provided for @obTermsAgree.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get obTermsAgree;

  /// No description provided for @obTermsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get obTermsPrivacy;

  /// No description provided for @pathSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick navigation'**
  String get pathSheetTitle;

  /// No description provided for @pathSheetCurrent.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get pathSheetCurrent;

  /// No description provided for @pathSheetHint.
  ///
  /// In en, this message translates to:
  /// **'Opens quick navigation'**
  String get pathSheetHint;

  /// No description provided for @setPathTip.
  ///
  /// In en, this message translates to:
  /// **'Tap a page title, or long-press back, to jump to any earlier page.'**
  String get setPathTip;

  /// No description provided for @proFaqTitle.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get proFaqTitle;

  /// No description provided for @proFaqLifetimeQ.
  ///
  /// In en, this message translates to:
  /// **'Is Lifetime a one-time payment?'**
  String get proFaqLifetimeQ;

  /// No description provided for @proFaqLifetimeA.
  ///
  /// In en, this message translates to:
  /// **'Yes. You pay once and it never renews.'**
  String get proFaqLifetimeA;

  /// No description provided for @proFaqIncludedQ.
  ///
  /// In en, this message translates to:
  /// **'What do I get with Pro, and what stays free?'**
  String get proFaqIncludedQ;

  /// No description provided for @proFaqIncludedA.
  ///
  /// In en, this message translates to:
  /// **'Pro adds Advanced Analytics, Reminders, Automatic Backups and custom themes, and removes the limits on SMS Import, Kuber Notes, Ask Kuber and Kuber Cards. Tracking, accounts, budgets, loans, investments, analytics and manual backup stay free.'**
  String get proFaqIncludedA;

  /// No description provided for @proFaqDevicesQ.
  ///
  /// In en, this message translates to:
  /// **'Can I use Pro on more than one device?'**
  String get proFaqDevicesQ;

  /// No description provided for @proFaqDevicesA.
  ///
  /// In en, this message translates to:
  /// **'Yes, on any phone signed in to the same Google account. Install Kuber and tap Restore purchases. Your data doesn\'t sync between phones, so use a backup to move it.'**
  String get proFaqDevicesA;

  /// No description provided for @proFaqCancelQ.
  ///
  /// In en, this message translates to:
  /// **'How do I cancel my subscription?'**
  String get proFaqCancelQ;

  /// No description provided for @proFaqCancelA.
  ///
  /// In en, this message translates to:
  /// **'Open the Play Store, tap your profile, then Payments and subscriptions. Pro stays on until the end of the period you\'ve paid for.'**
  String get proFaqCancelA;

  /// No description provided for @proFaqEndsQ.
  ///
  /// In en, this message translates to:
  /// **'What happens to my data if Pro ends?'**
  String get proFaqEndsQ;

  /// No description provided for @proFaqEndsA.
  ///
  /// In en, this message translates to:
  /// **'Nothing is deleted. Your data stays on your phone, and Pro features go back to their free limits. The theme returns to Kuber Signature.'**
  String get proFaqEndsA;

  /// No description provided for @proFaqPhoneQ.
  ///
  /// In en, this message translates to:
  /// **'I changed phones. How do I get Pro back?'**
  String get proFaqPhoneQ;

  /// No description provided for @proFaqPhoneA.
  ///
  /// In en, this message translates to:
  /// **'Sign in with the same Google account, install Kuber, and tap Restore purchases on this page. To bring your data too, restore a backup.'**
  String get proFaqPhoneA;

  /// No description provided for @proFaqPromoQ.
  ///
  /// In en, this message translates to:
  /// **'How do I use a promo code?'**
  String get proFaqPromoQ;

  /// No description provided for @proFaqPromoA.
  ///
  /// In en, this message translates to:
  /// **'Tap Redeem promo code on this page and enter your code. Kuber opens Google Play\'s redeem page. When you come back, Kuber checks for it automatically.'**
  String get proFaqPromoA;

  /// No description provided for @proFaqSecureQ.
  ///
  /// In en, this message translates to:
  /// **'Is my financial data secure?'**
  String get proFaqSecureQ;

  /// No description provided for @proFaqSecureA.
  ///
  /// In en, this message translates to:
  /// **'It stays on your phone. Kuber has no servers, no account and no analytics.'**
  String get proFaqSecureA;

  /// No description provided for @proFaqPaymentQ.
  ///
  /// In en, this message translates to:
  /// **'Can Kuber see my payment details?'**
  String get proFaqPaymentQ;

  /// No description provided for @proFaqPaymentA.
  ///
  /// In en, this message translates to:
  /// **'No. Google Play handles payments, and Kuber never sees your card or bank details.'**
  String get proFaqPaymentA;

  /// No description provided for @proFaqRefundQ.
  ///
  /// In en, this message translates to:
  /// **'Can I get a refund?'**
  String get proFaqRefundQ;

  /// No description provided for @proFaqRefundA.
  ///
  /// In en, this message translates to:
  /// **'Refunds are handled by Google Play under its refund policy.'**
  String get proFaqRefundA;

  /// No description provided for @obStartTagline.
  ///
  /// In en, this message translates to:
  /// **'Your money, on your phone'**
  String get obStartTagline;

  /// No description provided for @obLangTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get obLangTitle;

  /// No description provided for @obLangSub.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Settings'**
  String get obLangSub;

  /// No description provided for @obRestoreBusy.
  ///
  /// In en, this message translates to:
  /// **'Restoring your data'**
  String get obRestoreBusy;

  /// No description provided for @obRestoreStepTxns.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} transactions'**
  String obRestoreStepTxns(String done, String total);

  /// No description provided for @obRestoreStepItems.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} items'**
  String obRestoreStepItems(String done, String total);

  /// No description provided for @obRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore this backup'**
  String get obRestoreFailed;

  /// No description provided for @obRestoreFailedSub.
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t a Kuber backup, or it\'s damaged. Nothing on your phone was changed.'**
  String get obRestoreFailedSub;

  /// No description provided for @obRestoreRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get obRestoreRetry;

  /// No description provided for @obRestoreOtherFile.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get obRestoreOtherFile;

  /// No description provided for @obCsvBusy.
  ///
  /// In en, this message translates to:
  /// **'Importing your CSV'**
  String get obCsvBusy;

  /// No description provided for @obCsvStep.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} rows'**
  String obCsvStep(String done, String total);

  /// No description provided for @obCsvFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t import this file'**
  String get obCsvFailed;

  /// No description provided for @obCsvFailedSub.
  ///
  /// In en, this message translates to:
  /// **'Kuber can\'t read this CSV, or it\'s damaged. Nothing on your phone was changed.'**
  String get obCsvFailedSub;

  /// No description provided for @obNotifEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI, SIP or Subscriptions'**
  String get obNotifEmi;

  /// No description provided for @obNotifRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'A heads-up before any payment'**
  String get obNotifRemindersSub;

  /// No description provided for @setNotifLedger.
  ///
  /// In en, this message translates to:
  /// **'Lend and borrow reminders'**
  String get setNotifLedger;

  /// No description provided for @setNotifLedgerSub.
  ///
  /// In en, this message translates to:
  /// **'On the due dates you set'**
  String get setNotifLedgerSub;

  /// No description provided for @setNotifPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'These follow your phone\'s settings. Tap one to change it there.'**
  String get setNotifPhoneHint;

  /// No description provided for @obNotifBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget alerts'**
  String get obNotifBudget;

  /// No description provided for @obNotifBudgetSub.
  ///
  /// In en, this message translates to:
  /// **'When you get close to a limit'**
  String get obNotifBudgetSub;

  /// No description provided for @obNotifBackupRow.
  ///
  /// In en, this message translates to:
  /// **'Backup problems'**
  String get obNotifBackupRow;

  /// No description provided for @obNotifSampleTitle.
  ///
  /// In en, this message translates to:
  /// **'EMI due tomorrow'**
  String get obNotifSampleTitle;

  /// No description provided for @obNotifSampleBody.
  ///
  /// In en, this message translates to:
  /// **'SBI Home Loan · ₹24,350'**
  String get obNotifSampleBody;

  /// No description provided for @pathSheetSub.
  ///
  /// In en, this message translates to:
  /// **'Tap any page to open it'**
  String get pathSheetSub;

  /// No description provided for @pathSheetFromNotification.
  ///
  /// In en, this message translates to:
  /// **'Opened from a notification'**
  String get pathSheetFromNotification;

  /// No description provided for @setSecYours.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get setSecYours;

  /// No description provided for @setSecSafe.
  ///
  /// In en, this message translates to:
  /// **'Keep it safe'**
  String get setSecSafe;

  /// No description provided for @setSecHelp.
  ///
  /// In en, this message translates to:
  /// **'Help and more'**
  String get setSecHelp;

  /// No description provided for @setYourNameRow.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get setYourNameRow;

  /// No description provided for @setLookSub.
  ///
  /// In en, this message translates to:
  /// **'{theme} · {size} text size'**
  String setLookSub(String theme, String size);

  /// No description provided for @setPrefsSub.
  ///
  /// In en, this message translates to:
  /// **'{language} · {currency} · {format} format'**
  String setPrefsSub(String language, String currency, String format);

  /// No description provided for @setDrawerNone.
  ///
  /// In en, this message translates to:
  /// **'No extra icons'**
  String get setDrawerNone;

  /// No description provided for @setPrivacyPinOn.
  ///
  /// In en, this message translates to:
  /// **'Cards PIN on'**
  String get setPrivacyPinOn;

  /// No description provided for @setLastBackupAgo.
  ///
  /// In en, this message translates to:
  /// **'Last backup {ago}'**
  String setLastBackupAgo(String ago);

  /// No description provided for @setNoBackupYet.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get setNoBackupYet;

  /// No description provided for @setNoBackupSub.
  ///
  /// In en, this message translates to:
  /// **'Back up now to keep your data safe'**
  String get setNoBackupSub;

  /// No description provided for @setOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get setOn;

  /// No description provided for @setOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get setOff;

  /// No description provided for @setHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get setHelpTitle;

  /// No description provided for @setHelpSub.
  ///
  /// In en, this message translates to:
  /// **'App tutorial, send feedback'**
  String get setHelpSub;

  /// No description provided for @setActivitySub.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events, Money story archive'**
  String get setActivitySub;

  /// No description provided for @setVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String setVersion(String version);

  /// No description provided for @setBottomNav.
  ///
  /// In en, this message translates to:
  /// **'Bottom navigation'**
  String get setBottomNav;

  /// No description provided for @setNavStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get setNavStandard;

  /// No description provided for @setNavFloating.
  ///
  /// In en, this message translates to:
  /// **'Floating'**
  String get setNavFloating;

  /// No description provided for @setMoreLayout.
  ///
  /// In en, this message translates to:
  /// **'More tab layout'**
  String get setMoreLayout;

  /// No description provided for @setMoreLayoutSub.
  ///
  /// In en, this message translates to:
  /// **'Simple list or hero layout'**
  String get setMoreLayoutSub;

  /// No description provided for @setLayoutHero.
  ///
  /// In en, this message translates to:
  /// **'Hero'**
  String get setLayoutHero;

  /// No description provided for @setSecHomeAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Home and Analytics'**
  String get setSecHomeAnalytics;

  /// No description provided for @setHomeWidgets.
  ///
  /// In en, this message translates to:
  /// **'Home widgets'**
  String get setHomeWidgets;

  /// No description provided for @setAnalyticsWidgets.
  ///
  /// In en, this message translates to:
  /// **'Analytics widgets'**
  String get setAnalyticsWidgets;

  /// No description provided for @setWidgetsOn.
  ///
  /// In en, this message translates to:
  /// **'{count} on · drag to reorder'**
  String setWidgetsOn(String count);

  /// No description provided for @setGallerySub.
  ///
  /// In en, this message translates to:
  /// **'Kuber on your phone\'s home screen'**
  String get setGallerySub;

  /// No description provided for @setSecShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get setSecShortcuts;

  /// No description provided for @setQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get setQuickActions;

  /// No description provided for @setQuickActionsSub.
  ///
  /// In en, this message translates to:
  /// **'Long-press a tab for shortcuts'**
  String get setQuickActionsSub;

  /// No description provided for @setAddMenu.
  ///
  /// In en, this message translates to:
  /// **'Add menu'**
  String get setAddMenu;

  /// No description provided for @setAddMenuSub.
  ///
  /// In en, this message translates to:
  /// **'Long-press + for quick entries'**
  String get setAddMenuSub;

  /// No description provided for @setSecMoney.
  ///
  /// In en, this message translates to:
  /// **'Language and money'**
  String get setSecMoney;

  /// No description provided for @setCurrencySub.
  ///
  /// In en, this message translates to:
  /// **'Symbol shown on amounts'**
  String get setCurrencySub;

  /// No description provided for @setNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'Number format'**
  String get setNumberFormat;

  /// No description provided for @setNumLakh.
  ///
  /// In en, this message translates to:
  /// **'Lakh'**
  String get setNumLakh;

  /// No description provided for @setNumMillion.
  ///
  /// In en, this message translates to:
  /// **'Million'**
  String get setNumMillion;

  /// No description provided for @setShowCode.
  ///
  /// In en, this message translates to:
  /// **'Show currency code'**
  String get setShowCode;

  /// No description provided for @setShowCodeSub.
  ///
  /// In en, this message translates to:
  /// **'{withCode} instead of {withSymbol}'**
  String setShowCodeSub(String withCode, String withSymbol);

  /// No description provided for @setDefaultAccount.
  ///
  /// In en, this message translates to:
  /// **'Default account'**
  String get setDefaultAccount;

  /// No description provided for @setDefaultAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Picked first in Quick Add'**
  String get setDefaultAccountSub;

  /// No description provided for @setSecGestures.
  ///
  /// In en, this message translates to:
  /// **'Gestures'**
  String get setSecGestures;

  /// No description provided for @setSwipe.
  ///
  /// In en, this message translates to:
  /// **'Horizontal swipe'**
  String get setSwipe;

  /// No description provided for @setSwipeSub.
  ///
  /// In en, this message translates to:
  /// **'Swipe left or right to change tabs'**
  String get setSwipeSub;

  /// No description provided for @setPrivacyMode.
  ///
  /// In en, this message translates to:
  /// **'Privacy mode'**
  String get setPrivacyMode;

  /// No description provided for @setPrivacyModeSub.
  ///
  /// In en, this message translates to:
  /// **'Hide balances and amounts'**
  String get setPrivacyModeSub;

  /// No description provided for @setAppLock.
  ///
  /// In en, this message translates to:
  /// **'App lock'**
  String get setAppLock;

  /// No description provided for @setAppLockSub.
  ///
  /// In en, this message translates to:
  /// **'Ask for fingerprint or face to open Kuber'**
  String get setAppLockSub;

  /// No description provided for @setAppLockNoFp.
  ///
  /// In en, this message translates to:
  /// **'Needs a fingerprint or face on this phone'**
  String get setAppLockNoFp;

  /// No description provided for @setCardsFp.
  ///
  /// In en, this message translates to:
  /// **'Unlock with fingerprint'**
  String get setCardsFp;

  /// No description provided for @setCardsFpSub.
  ///
  /// In en, this message translates to:
  /// **'Only for Kuber Cards'**
  String get setCardsFpSub;

  /// No description provided for @setCardsFpNone.
  ///
  /// In en, this message translates to:
  /// **'Not set up on this phone'**
  String get setCardsFpNone;

  /// No description provided for @setCardsFpSearch.
  ///
  /// In en, this message translates to:
  /// **'Unlock Kuber Cards with fingerprint'**
  String get setCardsFpSearch;

  /// No description provided for @setCardsPinRow.
  ///
  /// In en, this message translates to:
  /// **'Cards PIN'**
  String get setCardsPinRow;

  /// No description provided for @setCardsPinRowSub.
  ///
  /// In en, this message translates to:
  /// **'On · Change PIN'**
  String get setCardsPinRowSub;

  /// No description provided for @setCardsPinSearch.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards PIN'**
  String get setCardsPinSearch;

  /// No description provided for @setNotesLock.
  ///
  /// In en, this message translates to:
  /// **'Require app lock for Notes'**
  String get setNotesLock;

  /// No description provided for @setNotesLockOn.
  ///
  /// In en, this message translates to:
  /// **'Ask for fingerprint or face to open Notes'**
  String get setNotesLockOn;

  /// No description provided for @setNotesLockOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on App lock first'**
  String get setNotesLockOff;

  /// No description provided for @setLocksInfo.
  ///
  /// In en, this message translates to:
  /// **'App lock and Kuber Cards unlock are separate. Changing one never changes the other.'**
  String get setLocksInfo;

  /// No description provided for @setLocksTitle.
  ///
  /// In en, this message translates to:
  /// **'Two separate locks'**
  String get setLocksTitle;

  /// No description provided for @setLocksApp.
  ///
  /// In en, this message translates to:
  /// **'asks for your fingerprint or face each time you open Kuber.'**
  String get setLocksApp;

  /// No description provided for @setLocksCards.
  ///
  /// In en, this message translates to:
  /// **'has its own lock: your Cards PIN, and fingerprint if you turn it on here. It works even when App lock is off.'**
  String get setLocksCards;

  /// No description provided for @setLocksNeither.
  ///
  /// In en, this message translates to:
  /// **'Turning one on or off never changes the other.'**
  String get setLocksNeither;

  /// No description provided for @setGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get setGotIt;

  /// No description provided for @setNoFp.
  ///
  /// In en, this message translates to:
  /// **'This phone has no fingerprint or face unlock set up. Your Kuber Cards PIN still works.'**
  String get setNoFp;

  /// No description provided for @setNoFpOpen.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get setNoFpOpen;

  /// No description provided for @setDrawerBody.
  ///
  /// In en, this message translates to:
  /// **'Give Kuber Cards, Notes or Reminders their own icon in your phone\'s app list. Each icon opens straight into that feature.'**
  String get setDrawerBody;

  /// No description provided for @setDrawerPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview in your app list'**
  String get setDrawerPreview;

  /// No description provided for @setDrawerRowSub.
  ///
  /// In en, this message translates to:
  /// **'Own icon in the app list'**
  String get setDrawerRowSub;

  /// No description provided for @setLastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get setLastBackup;

  /// No description provided for @setBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get setBackupNow;

  /// No description provided for @setSecBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get setSecBackup;

  /// No description provided for @setAutoBackups.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups'**
  String get setAutoBackups;

  /// No description provided for @setRestoreSub.
  ///
  /// In en, this message translates to:
  /// **'Replace the data on this phone'**
  String get setRestoreSub;

  /// No description provided for @setSecImport.
  ///
  /// In en, this message translates to:
  /// **'Import and export'**
  String get setSecImport;

  /// No description provided for @setImportCsvSub.
  ///
  /// In en, this message translates to:
  /// **'Bring in transactions from a spreadsheet'**
  String get setImportCsvSub;

  /// No description provided for @setImportKuber.
  ///
  /// In en, this message translates to:
  /// **'Import Kuber file'**
  String get setImportKuber;

  /// No description provided for @setImportKuberSub.
  ///
  /// In en, this message translates to:
  /// **'A JSON file exported from Kuber'**
  String get setImportKuberSub;

  /// No description provided for @setExport.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get setExport;

  /// No description provided for @setExportSub.
  ///
  /// In en, this message translates to:
  /// **'Save everything as a JSON file'**
  String get setExportSub;

  /// No description provided for @setSecDanger.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get setSecDanger;

  /// No description provided for @setClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all data'**
  String get setClear;

  /// No description provided for @setClearSub.
  ///
  /// In en, this message translates to:
  /// **'Deletes everything on this phone. Cannot be undone.'**
  String get setClearSub;

  /// No description provided for @setMockData.
  ///
  /// In en, this message translates to:
  /// **'Generate mock data'**
  String get setMockData;

  /// No description provided for @setNotifOffBody.
  ///
  /// In en, this message translates to:
  /// **'Reminders and alerts won\'t reach you.'**
  String get setNotifOffBody;

  /// No description provided for @setTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get setTurnOn;

  /// No description provided for @setNotifAllowedShort.
  ///
  /// In en, this message translates to:
  /// **'Allowed in phone settings'**
  String get setNotifAllowedShort;

  /// No description provided for @setSecSends.
  ///
  /// In en, this message translates to:
  /// **'What Kuber sends'**
  String get setSecSends;

  /// No description provided for @setNotifEmiSub.
  ///
  /// In en, this message translates to:
  /// **'When a payment is recorded'**
  String get setNotifEmiSub;

  /// No description provided for @setNotifBudgetSub.
  ///
  /// In en, this message translates to:
  /// **'At the limits you set on a budget'**
  String get setNotifBudgetSub;

  /// No description provided for @setNotifBackupSub.
  ///
  /// In en, this message translates to:
  /// **'When an automatic backup fails'**
  String get setNotifBackupSub;

  /// No description provided for @setNotifInboxSub.
  ///
  /// In en, this message translates to:
  /// **'Recent alerts and reminders'**
  String get setNotifInboxSub;

  /// No description provided for @setAppTutorial.
  ///
  /// In en, this message translates to:
  /// **'App tutorial'**
  String get setAppTutorial;

  /// No description provided for @setAppTutorialSub.
  ///
  /// In en, this message translates to:
  /// **'Replay the guided tour'**
  String get setAppTutorialSub;

  /// No description provided for @setSendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get setSendFeedback;

  /// No description provided for @setSendFeedbackSub.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to fix or add'**
  String get setSendFeedbackSub;

  /// No description provided for @setUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get setUpcoming;

  /// No description provided for @setUpcomingSub.
  ///
  /// In en, this message translates to:
  /// **'Everything coming up, in one place'**
  String get setUpcomingSub;

  /// No description provided for @setStories.
  ///
  /// In en, this message translates to:
  /// **'Money story archive'**
  String get setStories;

  /// No description provided for @proCardTry.
  ///
  /// In en, this message translates to:
  /// **'Try Kuber Pro'**
  String get proCardTry;

  /// No description provided for @proCardTrySub.
  ///
  /// In en, this message translates to:
  /// **'Unlock every feature. Pay once, no account.'**
  String get proCardTrySub;

  /// No description provided for @proCardActive.
  ///
  /// In en, this message translates to:
  /// **'Active since {date}. Thank you!'**
  String proCardActive(String date);

  /// No description provided for @proCardMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get proCardMonthly;

  /// No description provided for @proCardYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get proCardYearly;

  /// No description provided for @proCardLifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get proCardLifetime;

  /// No description provided for @proCardPromo.
  ///
  /// In en, this message translates to:
  /// **'Promo'**
  String get proCardPromo;

  /// No description provided for @proCardPromoForever.
  ///
  /// In en, this message translates to:
  /// **'Free lifetime. Thanks!'**
  String get proCardPromoForever;

  /// No description provided for @proCardPromoUntil.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}'**
  String proCardPromoUntil(String date);

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search More'**
  String get searchHint;

  /// No description provided for @searchAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get searchAll;

  /// No description provided for @searchFeatures.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get searchFeatures;

  /// No description provided for @searchLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get searchLoan;

  /// No description provided for @searchInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get searchInvestment;

  /// No description provided for @searchReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get searchReminder;

  /// No description provided for @searchYouLent.
  ///
  /// In en, this message translates to:
  /// **'You lent'**
  String get searchYouLent;

  /// No description provided for @searchYouBorrowed.
  ///
  /// In en, this message translates to:
  /// **'You borrowed'**
  String get searchYouBorrowed;

  /// No description provided for @searchSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get searchSettled;

  /// No description provided for @searchDue.
  ///
  /// In en, this message translates to:
  /// **'due {date}'**
  String searchDue(String date);

  /// No description provided for @searchEdited.
  ///
  /// In en, this message translates to:
  /// **'edited {date}'**
  String searchEdited(String date);

  /// No description provided for @searchEveryDay.
  ///
  /// In en, this message translates to:
  /// **'{amount} every day'**
  String searchEveryDay(String amount);

  /// No description provided for @searchEveryWeek.
  ///
  /// In en, this message translates to:
  /// **'{amount} every week'**
  String searchEveryWeek(String amount);

  /// No description provided for @searchEveryMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} every month'**
  String searchEveryMonth(String amount);

  /// No description provided for @searchEveryYear.
  ///
  /// In en, this message translates to:
  /// **'{amount} every year'**
  String searchEveryYear(String amount);

  /// No description provided for @searchSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all {count}'**
  String searchSeeAll(String count);

  /// No description provided for @searchMatches.
  ///
  /// In en, this message translates to:
  /// **'Matches: {words}'**
  String searchMatches(String words);

  /// No description provided for @searchRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get searchRecent;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClear;

  /// No description provided for @searchTry.
  ///
  /// In en, this message translates to:
  /// **'Try searching'**
  String get searchTry;

  /// No description provided for @searchTryDark.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get searchTryDark;

  /// No description provided for @searchTryBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get searchTryBackup;

  /// No description provided for @searchTryEmi.
  ///
  /// In en, this message translates to:
  /// **'EMI calculator'**
  String get searchTryEmi;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results for “{query}”'**
  String searchNoResults(String query);

  /// No description provided for @searchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'Search looks at names and titles across More: settings, accounts, categories, tags, money plans, people, cards, notes and tools. Try a shorter word.'**
  String get searchNoResultsBody;

  /// No description provided for @searchShorter.
  ///
  /// In en, this message translates to:
  /// **'Search “{word}”'**
  String searchShorter(String word);

  /// No description provided for @searchTransaction.
  ///
  /// In en, this message translates to:
  /// **'Looking for a transaction?'**
  String get searchTransaction;

  /// No description provided for @searchInHistory.
  ///
  /// In en, this message translates to:
  /// **'Search in History'**
  String get searchInHistory;

  /// No description provided for @searchLoading.
  ///
  /// In en, this message translates to:
  /// **'Looking in your accounts, loans and more'**
  String get searchLoading;

  /// No description provided for @searchPrivateNote.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards and Notes match by name and title only. Card numbers and note text are never searched.'**
  String get searchPrivateNote;

  /// No description provided for @setKwFeedback.
  ///
  /// In en, this message translates to:
  /// **'feedback bug report suggest contact'**
  String get setKwFeedback;

  /// No description provided for @setKwExpressive.
  ///
  /// In en, this message translates to:
  /// **'expressive colour color vivid tint'**
  String get setKwExpressive;

  /// No description provided for @setKwPureBlack.
  ///
  /// In en, this message translates to:
  /// **'dark black amoled oled night theme'**
  String get setKwPureBlack;

  /// No description provided for @searchTagSub.
  ///
  /// In en, this message translates to:
  /// **'Tag · {count, plural, one{1 transaction} other{{count} transactions}}'**
  String searchTagSub(int count);

  /// No description provided for @msLoansInterestCalc.
  ///
  /// In en, this message translates to:
  /// **'Interest calculation'**
  String get msLoansInterestCalc;

  /// No description provided for @msLoansInterestCalcValue.
  ///
  /// In en, this message translates to:
  /// **'Interest calculation: {method}'**
  String msLoansInterestCalcValue(String method);

  /// No description provided for @msLoansMethodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get msLoansMethodMonthly;

  /// No description provided for @msLoansMethodDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get msLoansMethodDaily;

  /// No description provided for @msLoansMethodMonthlySub.
  ///
  /// In en, this message translates to:
  /// **'The yearly rate divided by 12, the same every month'**
  String get msLoansMethodMonthlySub;

  /// No description provided for @msLoansMethodDailySub.
  ///
  /// In en, this message translates to:
  /// **'The actual days since your last EMI, like most banks'**
  String get msLoansMethodDailySub;

  /// No description provided for @msLoansLastEmi.
  ///
  /// In en, this message translates to:
  /// **'Last EMI'**
  String get msLoansLastEmi;

  /// No description provided for @msLoansMethodRecorded.
  ///
  /// In en, this message translates to:
  /// **'EMIs you\'ve already recorded stay as they are. Only the ones ahead change.'**
  String get msLoansMethodRecorded;

  /// No description provided for @msLoansMethodSwitch.
  ///
  /// In en, this message translates to:
  /// **'Switch to {method}'**
  String msLoansMethodSwitch(String method);

  /// No description provided for @msLoansDailyHint.
  ///
  /// In en, this message translates to:
  /// **'Your bank may count interest by days.'**
  String get msLoansDailyHint;

  /// No description provided for @msInfoMethodLine.
  ///
  /// In en, this message translates to:
  /// **'Monthly: your yearly rate divided by 12 is charged every month, so every month costs the same.\n\nDaily: interest is counted for the actual days since your last EMI, at your yearly rate divided by 365. A 31-day month costs a little more and February a little less. Over a year they come out almost the same.\n\nMost Indian banks use daily. If your statement doesn\'t match Kuber, try it.'**
  String get msInfoMethodLine;

  /// No description provided for @msInfoMethodRow1.
  ///
  /// In en, this message translates to:
  /// **'Monthly, any month'**
  String get msInfoMethodRow1;

  /// No description provided for @msInfoMethodRow2.
  ///
  /// In en, this message translates to:
  /// **'Daily, a 31-day month'**
  String get msInfoMethodRow2;

  /// No description provided for @msInfoMethodRow3.
  ///
  /// In en, this message translates to:
  /// **'Daily, February'**
  String get msInfoMethodRow3;

  /// No description provided for @msInfoMethodSentence.
  ///
  /// In en, this message translates to:
  /// **'Interest on {amount} at 9% a year:'**
  String msInfoMethodSentence(String amount);

  /// No description provided for @deleteLoanAction.
  ///
  /// In en, this message translates to:
  /// **'Delete loan'**
  String get deleteLoanAction;

  /// No description provided for @saveFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the file. Pick another folder.'**
  String get saveFileFailed;

  /// No description provided for @saveFileShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t share the file. Try again.'**
  String get saveFileShareFailed;

  /// No description provided for @saveFileCsvNoViews.
  ///
  /// In en, this message translates to:
  /// **'CSV backups don\'t include saved views. Use a JSON backup to keep them.'**
  String get saveFileCsvNoViews;

  /// No description provided for @historyMenuAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Custom Dashboard'**
  String get historyMenuAdvanced;

  /// No description provided for @filterSelectedN.
  ///
  /// In en, this message translates to:
  /// **'· {n} selected'**
  String filterSelectedN(int n);

  /// No description provided for @filterSearchCategories.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get filterSearchCategories;

  /// No description provided for @filterSearchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags'**
  String get filterSearchTags;

  /// No description provided for @filterNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No {section} match “{text}”'**
  String filterNoMatch(String section, String text);

  /// No description provided for @filterTryAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Need AND / OR filters? Try {link}'**
  String filterTryAdvanced(String link);

  /// No description provided for @setSecProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get setSecProfile;

  /// No description provided for @setSecAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get setSecAbout;

  /// No description provided for @setSecPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get setSecPermissions;

  /// No description provided for @menuAdvancedHistory.
  ///
  /// In en, this message translates to:
  /// **'Custom Dashboard'**
  String get menuAdvancedHistory;

  /// No description provided for @menuAdvancedHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Filter, group and chart every transaction'**
  String get menuAdvancedHistoryDesc;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Kuber?'**
  String get rateTitle;

  /// No description provided for @rateBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber is built and run by one person. A quick rating on the Play Store helps other people find it, and it lets me keep building features you asked for. It takes less than a minute.'**
  String get rateBody;

  /// No description provided for @rateCta.
  ///
  /// In en, this message translates to:
  /// **'Rate on Play Store'**
  String get rateCta;

  /// No description provided for @rateRefer.
  ///
  /// In en, this message translates to:
  /// **'Refer'**
  String get rateRefer;

  /// No description provided for @rateLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get rateLater;

  /// No description provided for @rateNever.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show this again'**
  String get rateNever;

  /// No description provided for @ahdGateHeadline.
  ///
  /// In en, this message translates to:
  /// **'Filter, group and chart every transaction'**
  String get ahdGateHeadline;

  /// No description provided for @ahdGatePill.
  ///
  /// In en, this message translates to:
  /// **'Kuber Pro'**
  String get ahdGatePill;

  /// No description provided for @ahdGateB1.
  ///
  /// In en, this message translates to:
  /// **'Combine filters with and, or and not'**
  String get ahdGateB1;

  /// No description provided for @ahdGateB2.
  ///
  /// In en, this message translates to:
  /// **'Group by category, account, tag, month and more'**
  String get ahdGateB2;

  /// No description provided for @ahdGateB3.
  ///
  /// In en, this message translates to:
  /// **'Totals and charts that follow your filter'**
  String get ahdGateB3;

  /// No description provided for @ahdGateB4.
  ///
  /// In en, this message translates to:
  /// **'Save views and export the results as CSV'**
  String get ahdGateB4;

  /// No description provided for @ahdGateCta.
  ///
  /// In en, this message translates to:
  /// **'See Kuber Pro'**
  String get ahdGateCta;

  /// No description provided for @ahdGateSample.
  ///
  /// In en, this message translates to:
  /// **'Sample data'**
  String get ahdGateSample;

  /// No description provided for @ahdGateSheetHeadline.
  ///
  /// In en, this message translates to:
  /// **'Custom Dashboard is a Kuber Pro feature'**
  String get ahdGateSheetHeadline;

  /// No description provided for @ahdGateSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Type or build any filter over all your transactions, group and chart the results, save views and export them as CSV with Kuber Pro.'**
  String get ahdGateSheetBody;

  /// No description provided for @ahdTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Dashboard'**
  String get ahdTitle;

  /// No description provided for @ahdMenuSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved views'**
  String get ahdMenuSaved;

  /// No description provided for @ahdSavedN.
  ///
  /// In en, this message translates to:
  /// **'{n} saved'**
  String ahdSavedN(int n);

  /// No description provided for @ahdMenuSave.
  ///
  /// In en, this message translates to:
  /// **'Save this view'**
  String get ahdMenuSave;

  /// No description provided for @ahdMenuExport.
  ///
  /// In en, this message translates to:
  /// **'Export results (CSV)'**
  String get ahdMenuExport;

  /// No description provided for @ahdTxnN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{{n} transaction} other{{n} transactions}}'**
  String ahdTxnN(int n);

  /// No description provided for @ahdMenuClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get ahdMenuClear;

  /// No description provided for @ahdMenuHelp.
  ///
  /// In en, this message translates to:
  /// **'How this page works'**
  String get ahdMenuHelp;

  /// No description provided for @ahdFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get ahdFilter;

  /// No description provided for @ahdGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get ahdGroup;

  /// No description provided for @ahdSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get ahdSort;

  /// No description provided for @ahdSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get ahdSaved;

  /// No description provided for @ahdSavedEdited.
  ///
  /// In en, this message translates to:
  /// **'Saved · edited'**
  String get ahdSavedEdited;

  /// No description provided for @ahdNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get ahdNone;

  /// No description provided for @ahdClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get ahdClearAll;

  /// No description provided for @ahdClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear filters, grouping, sorting and charts?'**
  String get ahdClearTitle;

  /// No description provided for @ahdClearBody.
  ///
  /// In en, this message translates to:
  /// **'Saved views are not changed.'**
  String get ahdClearBody;

  /// No description provided for @ahdStartLine.
  ///
  /// In en, this message translates to:
  /// **'Pick a filter or a grouping to start, or open a saved view.'**
  String get ahdStartLine;

  /// No description provided for @ahdAddFilter.
  ///
  /// In en, this message translates to:
  /// **'Add filter'**
  String get ahdAddFilter;

  /// No description provided for @ahdAddFilterSub.
  ///
  /// In en, this message translates to:
  /// **'Category, amount, date and more'**
  String get ahdAddFilterSub;

  /// No description provided for @ahdGroupBy.
  ///
  /// In en, this message translates to:
  /// **'Group by'**
  String get ahdGroupBy;

  /// No description provided for @ahdGroupBySub.
  ///
  /// In en, this message translates to:
  /// **'Category, account, month and more'**
  String get ahdGroupBySub;

  /// No description provided for @ahdOpenSaved.
  ///
  /// In en, this message translates to:
  /// **'Open saved'**
  String get ahdOpenSaved;

  /// No description provided for @ahdSavedViewsN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{{n} saved view} other{{n} saved views}}'**
  String ahdSavedViewsN(int n);

  /// No description provided for @ahdNothingSaved.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet'**
  String get ahdNothingSaved;

  /// No description provided for @ahdTryOne.
  ///
  /// In en, this message translates to:
  /// **'Try one'**
  String get ahdTryOne;

  /// No description provided for @ahdEx1.
  ///
  /// In en, this message translates to:
  /// **'Food over ₹500 this year'**
  String get ahdEx1;

  /// No description provided for @ahdEx2.
  ///
  /// In en, this message translates to:
  /// **'Untagged expenses'**
  String get ahdEx2;

  /// No description provided for @ahdEx3.
  ///
  /// In en, this message translates to:
  /// **'Travel in 2026 by month'**
  String get ahdEx3;

  /// No description provided for @ahdYourSaved.
  ///
  /// In en, this message translates to:
  /// **'Your saved views'**
  String get ahdYourSaved;

  /// No description provided for @ahdCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get ahdCategory;

  /// No description provided for @ahdAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get ahdAccount;

  /// No description provided for @ahdTag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get ahdTag;

  /// No description provided for @ahdType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ahdType;

  /// No description provided for @ahdSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get ahdSource;

  /// No description provided for @ahdMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get ahdMonth;

  /// No description provided for @ahdYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get ahdYear;

  /// No description provided for @ahdDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ahdDate;

  /// No description provided for @ahdAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get ahdAmount;

  /// No description provided for @ahdTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ahdTotal;

  /// No description provided for @ahdCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get ahdCount;

  /// No description provided for @ahdName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get ahdName;

  /// No description provided for @ahdAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get ahdAverage;

  /// No description provided for @ahdSortTxns.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get ahdSortTxns;

  /// No description provided for @ahdSortGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get ahdSortGroups;

  /// No description provided for @ahdNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get ahdNewest;

  /// No description provided for @ahdOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get ahdOldest;

  /// No description provided for @ahdHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest first'**
  String get ahdHighest;

  /// No description provided for @ahdLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest first'**
  String get ahdLowest;

  /// No description provided for @ahdAtoZ.
  ///
  /// In en, this message translates to:
  /// **'A to Z'**
  String get ahdAtoZ;

  /// No description provided for @ahdZtoA.
  ///
  /// In en, this message translates to:
  /// **'Z to A'**
  String get ahdZtoA;

  /// No description provided for @ahdGroupHelp.
  ///
  /// In en, this message translates to:
  /// **'Group by Month or Year to see a trend. There is no day grouping; use Sort by date instead.'**
  String get ahdGroupHelp;

  /// No description provided for @ahdInfoGroup1.
  ///
  /// In en, this message translates to:
  /// **'Puts matching transactions into groups and shows one row per group with its count, total and share. Tap a group to see its transactions.'**
  String get ahdInfoGroup1;

  /// No description provided for @ahdInfoGroup2.
  ///
  /// In en, this message translates to:
  /// **'Month and Year show a trend over time. A transaction with 2 tags is counted in both tag groups.'**
  String get ahdInfoGroup2;

  /// No description provided for @ahdInfoSort1.
  ///
  /// In en, this message translates to:
  /// **'Without groups, sort transactions by date, amount, category or account. With groups, sort the groups by total, count or name.'**
  String get ahdInfoSort1;

  /// No description provided for @ahdInfoSort2.
  ///
  /// In en, this message translates to:
  /// **'Inside a group\'s sheet, transactions are always newest first.'**
  String get ahdInfoSort2;

  /// No description provided for @ahdInfoChart1.
  ///
  /// In en, this message translates to:
  /// **'Add up to 4 charts. Each one follows your filter and splits the results its own way.'**
  String get ahdInfoChart1;

  /// No description provided for @ahdInfoChart2.
  ///
  /// In en, this message translates to:
  /// **'Pick a donut or bars to compare categories, accounts, tags, types or sources. Pick a line for a trend by month or year. Tap a part to see its value, then View transactions.'**
  String get ahdInfoChart2;

  /// No description provided for @ahdInfoSaved1.
  ///
  /// In en, this message translates to:
  /// **'A saved view keeps the whole page: the filter, group, sort, every chart with its type, split, measure and position, and the KPI cards.'**
  String get ahdInfoSaved1;

  /// No description provided for @ahdInfoSaved2.
  ///
  /// In en, this message translates to:
  /// **'If you change a saved view, choose Save changes to update it or Save as new to keep both. Saved views are included in your JSON backup.'**
  String get ahdInfoSaved2;

  /// No description provided for @ahdInfoKpi.
  ///
  /// In en, this message translates to:
  /// **'Pick which numbers show at the top and drag to reorder them. Saved views remember this choice.'**
  String get ahdInfoKpi;

  /// No description provided for @ahdKpiTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get ahdKpiTransactions;

  /// No description provided for @ahdKpiIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get ahdKpiIncome;

  /// No description provided for @ahdKpiExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get ahdKpiExpense;

  /// No description provided for @ahdKpiNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get ahdKpiNet;

  /// No description provided for @ahdKpiAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get ahdKpiAverage;

  /// No description provided for @ahdKpiAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get ahdKpiAttachments;

  /// No description provided for @ahdKpiLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get ahdKpiLargest;

  /// No description provided for @ahdKpiEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get ahdKpiEdit;

  /// No description provided for @ahdKpiSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'KPI cards'**
  String get ahdKpiSheetTitle;

  /// No description provided for @ahdKpiSheetDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick what shows at the top. Drag to reorder.'**
  String get ahdKpiSheetDesc;

  /// No description provided for @ahdKpiSheetNote.
  ///
  /// In en, this message translates to:
  /// **'Saved views remember this choice.'**
  String get ahdKpiSheetNote;

  /// No description provided for @ahdReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get ahdReset;

  /// No description provided for @ahdAddChartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a chart'**
  String get ahdAddChartEmpty;

  /// No description provided for @ahdAddChartHint.
  ///
  /// In en, this message translates to:
  /// **'Donut, bars or line'**
  String get ahdAddChartHint;

  /// No description provided for @ahdAddChartN.
  ///
  /// In en, this message translates to:
  /// **'Add chart · {n} of 4'**
  String ahdAddChartN(int n);

  /// No description provided for @ahdChartsFull.
  ///
  /// In en, this message translates to:
  /// **'4 of 4 charts. Remove one to add another.'**
  String get ahdChartsFull;

  /// No description provided for @ahdMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get ahdMoveUp;

  /// No description provided for @ahdMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get ahdMoveDown;

  /// No description provided for @ahdRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get ahdRemove;

  /// No description provided for @ahdChartRemoved.
  ///
  /// In en, this message translates to:
  /// **'Chart removed'**
  String get ahdChartRemoved;

  /// No description provided for @ahdUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get ahdUndo;

  /// No description provided for @ahdDonut.
  ///
  /// In en, this message translates to:
  /// **'Donut'**
  String get ahdDonut;

  /// No description provided for @ahdBars.
  ///
  /// In en, this message translates to:
  /// **'Bars'**
  String get ahdBars;

  /// No description provided for @ahdLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get ahdLine;

  /// No description provided for @ahdCardTitle.
  ///
  /// In en, this message translates to:
  /// **'{measure} by {split}'**
  String ahdCardTitle(String measure, String split);

  /// No description provided for @ahdCardSub.
  ///
  /// In en, this message translates to:
  /// **'{type} · {count}'**
  String ahdCardSub(String type, String count);

  /// No description provided for @ahdStLine.
  ///
  /// In en, this message translates to:
  /// **'A line needs at least 2 months of data.'**
  String get ahdStLine;

  /// No description provided for @ahdStNoTags.
  ///
  /// In en, this message translates to:
  /// **'No tags in these results.'**
  String get ahdStNoTags;

  /// No description provided for @ahdStNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts in these results.'**
  String get ahdStNoAccounts;

  /// No description provided for @ahdStNoCategories.
  ///
  /// In en, this message translates to:
  /// **'No categories in these results.'**
  String get ahdStNoCategories;

  /// No description provided for @ahdStNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to split in these results.'**
  String get ahdStNothing;

  /// No description provided for @ahdStWrongCombo.
  ///
  /// In en, this message translates to:
  /// **'Line charts work by month or year. Change the split or the chart type.'**
  String get ahdStWrongCombo;

  /// No description provided for @ahdSplitByMonth.
  ///
  /// In en, this message translates to:
  /// **'Split by month'**
  String get ahdSplitByMonth;

  /// No description provided for @ahdChangeChart.
  ///
  /// In en, this message translates to:
  /// **'Change chart'**
  String get ahdChangeChart;

  /// No description provided for @ahdStNoResults.
  ///
  /// In en, this message translates to:
  /// **'No transactions match this filter.'**
  String get ahdStNoResults;

  /// No description provided for @ahdBuilderAdd.
  ///
  /// In en, this message translates to:
  /// **'Add chart'**
  String get ahdBuilderAdd;

  /// No description provided for @ahdBuilderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit chart'**
  String get ahdBuilderEdit;

  /// No description provided for @ahdChartType.
  ///
  /// In en, this message translates to:
  /// **'Chart type'**
  String get ahdChartType;

  /// No description provided for @ahdSplitBy.
  ///
  /// In en, this message translates to:
  /// **'Split by'**
  String get ahdSplitBy;

  /// No description provided for @ahdShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get ahdShow;

  /// No description provided for @ahdCurrentGroup.
  ///
  /// In en, this message translates to:
  /// **'Current group'**
  String get ahdCurrentGroup;

  /// No description provided for @ahdUpdateChart.
  ///
  /// In en, this message translates to:
  /// **'Update chart'**
  String get ahdUpdateChart;

  /// No description provided for @ahdRemoveChart.
  ///
  /// In en, this message translates to:
  /// **'Remove chart'**
  String get ahdRemoveChart;

  /// No description provided for @ahdBlkNoTags.
  ///
  /// In en, this message translates to:
  /// **'No tags in these results'**
  String get ahdBlkNoTags;

  /// No description provided for @ahdBlkOneAccount.
  ///
  /// In en, this message translates to:
  /// **'Only one account in these results'**
  String get ahdBlkOneAccount;

  /// No description provided for @ahdBlkOneType.
  ///
  /// In en, this message translates to:
  /// **'Only one type in these results'**
  String get ahdBlkOneType;

  /// No description provided for @ahdBlkOneSource.
  ///
  /// In en, this message translates to:
  /// **'Only one source in these results'**
  String get ahdBlkOneSource;

  /// No description provided for @ahdBlkOneCategory.
  ///
  /// In en, this message translates to:
  /// **'Only one category in these results'**
  String get ahdBlkOneCategory;

  /// No description provided for @ahdBlkOneMonth.
  ///
  /// In en, this message translates to:
  /// **'All results are in one month'**
  String get ahdBlkOneMonth;

  /// No description provided for @ahdBlkOneYear.
  ///
  /// In en, this message translates to:
  /// **'All results are in one year'**
  String get ahdBlkOneYear;

  /// No description provided for @ahdTagNote.
  ///
  /// In en, this message translates to:
  /// **'Transactions with more than one tag appear in each tag group, so totals can add up to more than the overall total.'**
  String get ahdTagNote;

  /// No description provided for @ahdLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get ahdLoadMore;

  /// No description provided for @ahdEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No transactions match'**
  String get ahdEmptyTitle;

  /// No description provided for @ahdEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing on this phone matches all of these. Try a lower amount or remove a filter.'**
  String get ahdEmptyBody;

  /// No description provided for @ahdErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load results'**
  String get ahdErrorTitle;

  /// No description provided for @ahdErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while reading your transactions. Your data is safe and nothing was changed.'**
  String get ahdErrorBody;

  /// No description provided for @ahdTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get ahdTryAgain;

  /// No description provided for @ahdGsTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ahdGsTotal;

  /// No description provided for @ahdGsLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest'**
  String get ahdGsLargest;

  /// No description provided for @ahdChanged.
  ///
  /// In en, this message translates to:
  /// **'You changed {name}'**
  String ahdChanged(String name);

  /// No description provided for @ahdChFilter.
  ///
  /// In en, this message translates to:
  /// **'Changed the filter'**
  String get ahdChFilter;

  /// No description provided for @ahdChGroup.
  ///
  /// In en, this message translates to:
  /// **'Changed the grouping'**
  String get ahdChGroup;

  /// No description provided for @ahdChSort.
  ///
  /// In en, this message translates to:
  /// **'Changed the sort'**
  String get ahdChSort;

  /// No description provided for @ahdChKpis.
  ///
  /// In en, this message translates to:
  /// **'Changed the KPI cards'**
  String get ahdChKpis;

  /// No description provided for @ahdChAdded.
  ///
  /// In en, this message translates to:
  /// **'Added a chart'**
  String get ahdChAdded;

  /// No description provided for @ahdChRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed a chart'**
  String get ahdChRemoved;

  /// No description provided for @ahdChMoved.
  ///
  /// In en, this message translates to:
  /// **'Moved a chart'**
  String get ahdChMoved;

  /// No description provided for @ahdChEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited a chart'**
  String get ahdChEdited;

  /// No description provided for @ahdSaveAsNew.
  ///
  /// In en, this message translates to:
  /// **'Save as new'**
  String get ahdSaveAsNew;

  /// No description provided for @ahdSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get ahdSaveChanges;

  /// No description provided for @ahdUpdated.
  ///
  /// In en, this message translates to:
  /// **'{name} updated'**
  String ahdUpdated(String name);

  /// No description provided for @ahdSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save this view'**
  String get ahdSaveTitle;

  /// No description provided for @ahdNameHint.
  ///
  /// In en, this message translates to:
  /// **'Give this view a name'**
  String get ahdNameHint;

  /// No description provided for @ahdNameTaken.
  ///
  /// In en, this message translates to:
  /// **'You already have a view called {name}'**
  String ahdNameTaken(String name);

  /// No description provided for @ahdSumFilters.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{{n} filter} other{{n} filters}}'**
  String ahdSumFilters(int n);

  /// No description provided for @ahdSumGrouped.
  ///
  /// In en, this message translates to:
  /// **'grouped by {group}'**
  String ahdSumGrouped(String group);

  /// No description provided for @ahdSumSorted.
  ///
  /// In en, this message translates to:
  /// **'sorted by {field}'**
  String ahdSumSorted(String field);

  /// No description provided for @ahdSumCharts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{{n} chart} other{{n} charts}}'**
  String ahdSumCharts(int n);

  /// No description provided for @ahdSumEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing set yet'**
  String get ahdSumEmpty;

  /// No description provided for @ahdWhatSaved.
  ///
  /// In en, this message translates to:
  /// **'What will be saved'**
  String get ahdWhatSaved;

  /// No description provided for @ahdWsFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get ahdWsFilter;

  /// No description provided for @ahdWsGroup.
  ///
  /// In en, this message translates to:
  /// **'Group by'**
  String get ahdWsGroup;

  /// No description provided for @ahdWsSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get ahdWsSort;

  /// No description provided for @ahdWsCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get ahdWsCharts;

  /// No description provided for @ahdWsKpis.
  ///
  /// In en, this message translates to:
  /// **'KPI cards'**
  String get ahdWsKpis;

  /// No description provided for @ahdNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get ahdNotSet;

  /// No description provided for @ahdKpisShown.
  ///
  /// In en, this message translates to:
  /// **'{n} shown'**
  String ahdKpisShown(int n);

  /// No description provided for @ahdBackupNote.
  ///
  /// In en, this message translates to:
  /// **'Included in your JSON backup.'**
  String get ahdBackupNote;

  /// No description provided for @ahdSavedSnack.
  ///
  /// In en, this message translates to:
  /// **'Saved as {name}'**
  String ahdSavedSnack(String name);

  /// No description provided for @ahdSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved views'**
  String get ahdSavedTitle;

  /// No description provided for @ahdSavedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved views yet'**
  String get ahdSavedEmptyTitle;

  /// No description provided for @ahdSavedEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Set up a filter, grouping or charts, then choose Save this view in the menu.'**
  String get ahdSavedEmptyBody;

  /// No description provided for @ahdRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get ahdRename;

  /// No description provided for @ahdRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename view'**
  String get ahdRenameTitle;

  /// No description provided for @ahdDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String ahdDeleteTitle(String name);

  /// No description provided for @ahdDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the saved view only. Your transactions stay as they are.'**
  String get ahdDeleteBody;

  /// No description provided for @ahdExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export results'**
  String get ahdExportTitle;

  /// No description provided for @ahdExportFilter.
  ///
  /// In en, this message translates to:
  /// **'Your current filter'**
  String get ahdExportFilter;

  /// No description provided for @ahdExportNoFilter.
  ///
  /// In en, this message translates to:
  /// **'No filter'**
  String get ahdExportNoFilter;

  /// No description provided for @ahdExportNote.
  ///
  /// In en, this message translates to:
  /// **'Exactly these {n} transactions, in the same columns as the History CSV export. Grouping and charts are not exported.'**
  String ahdExportNote(String n);

  /// No description provided for @ahdExportSave.
  ///
  /// In en, this message translates to:
  /// **'Save to folder'**
  String get ahdExportSave;

  /// No description provided for @ahdExportShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get ahdExportShare;

  /// No description provided for @ahdExportSaved.
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get ahdExportSaved;

  /// No description provided for @ahdExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t build the file. Nothing was changed.'**
  String get ahdExportFailed;

  /// No description provided for @ahdHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'How this page works'**
  String get ahdHelpTitle;

  /// No description provided for @ahdHelpFilter.
  ///
  /// In en, this message translates to:
  /// **'Tap Filter to pick what to see: a category, an amount, dates and more.'**
  String get ahdHelpFilter;

  /// No description provided for @ahdHelpGroup.
  ///
  /// In en, this message translates to:
  /// **'Puts results into rows by category, account, tag, month and more.'**
  String get ahdHelpGroup;

  /// No description provided for @ahdHelpSort.
  ///
  /// In en, this message translates to:
  /// **'Changes the order of transactions or groups.'**
  String get ahdHelpSort;

  /// No description provided for @ahdHelpCharts.
  ///
  /// In en, this message translates to:
  /// **'Add up to 4 charts. Each one follows your filter. Tap a part to open it.'**
  String get ahdHelpCharts;

  /// No description provided for @ahdHelpSaved.
  ///
  /// In en, this message translates to:
  /// **'Saves the whole page so you can open it again with one tap.'**
  String get ahdHelpSaved;

  /// No description provided for @ahdCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get ahdCharts;

  /// No description provided for @ahdInfoOpen.
  ///
  /// In en, this message translates to:
  /// **'About this'**
  String get ahdInfoOpen;

  /// No description provided for @loanSplitNotice.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 EMI doesn\'t match your loan schedule.} other{{n} EMIs don\'t match your loan schedule.}}'**
  String loanSplitNotice(int n);

  /// No description provided for @loanSplitNoticeSub.
  ///
  /// In en, this message translates to:
  /// **'Their interest and principal split is off. Amounts paid are fine.'**
  String get loanSplitNoticeSub;

  /// No description provided for @loanSplitFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get loanSplitFix;

  /// No description provided for @loanFixTitle.
  ///
  /// In en, this message translates to:
  /// **'Fix EMI splits'**
  String get loanFixTitle;

  /// No description provided for @loanFixCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 EMI} other{{n} EMIs}}'**
  String loanFixCount(int n);

  /// No description provided for @loanFixRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String loanFixRange(String from, String to);

  /// No description provided for @loanFixNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get loanFixNow;

  /// No description provided for @loanFixAfter.
  ///
  /// In en, this message translates to:
  /// **'After fix'**
  String get loanFixAfter;

  /// No description provided for @loanFixInterest.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get loanFixInterest;

  /// No description provided for @loanFixPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get loanFixPrincipal;

  /// No description provided for @loanFixTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get loanFixTotalPaid;

  /// No description provided for @loanFixSame.
  ///
  /// In en, this message translates to:
  /// **'Same'**
  String get loanFixSame;

  /// No description provided for @loanFixKept.
  ///
  /// In en, this message translates to:
  /// **'EMIs you edited stay as they are ({n} kept)'**
  String loanFixKept(int n);

  /// No description provided for @loanFixInfo.
  ///
  /// In en, this message translates to:
  /// **'Only the split between interest and principal changes. Amounts, dates and accounts stay the same. Outstanding becomes {amount}.'**
  String loanFixInfo(String amount);

  /// No description provided for @loanFixing.
  ///
  /// In en, this message translates to:
  /// **'Fixing'**
  String get loanFixing;

  /// No description provided for @loanFixedSnack.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 EMI fixed.} other{{n} EMIs fixed.}} Outstanding is now {amount}.'**
  String loanFixedSnack(int n, String amount);

  /// No description provided for @loanFixUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get loanFixUndo;

  /// No description provided for @loanRecheck.
  ///
  /// In en, this message translates to:
  /// **'Recheck EMI splits'**
  String get loanRecheck;

  /// No description provided for @loanAllMatch.
  ///
  /// In en, this message translates to:
  /// **'Everything matches. All {n} EMIs follow your loan schedule.'**
  String loanAllMatch(int n);

  /// No description provided for @loanFixLonger.
  ///
  /// In en, this message translates to:
  /// **'Your loan got longer because later parts were added while keeping the same EMI.'**
  String get loanFixLonger;

  /// No description provided for @historyMenuAdvancedSub.
  ///
  /// In en, this message translates to:
  /// **'AND / OR filters, groups, charts'**
  String get historyMenuAdvancedSub;

  /// No description provided for @ahqFieldType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get ahqFieldType;

  /// No description provided for @ahqFieldAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get ahqFieldAmount;

  /// No description provided for @ahqFieldCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get ahqFieldCategory;

  /// No description provided for @ahqFieldAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get ahqFieldAccount;

  /// No description provided for @ahqFieldTag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get ahqFieldTag;

  /// No description provided for @ahqFieldDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ahqFieldDate;

  /// No description provided for @ahqFieldWords.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get ahqFieldWords;

  /// No description provided for @ahqFieldHas.
  ///
  /// In en, this message translates to:
  /// **'Has'**
  String get ahqFieldHas;

  /// No description provided for @ahqFieldSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get ahqFieldSource;

  /// No description provided for @ahqFieldSubType.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get ahqFieldSubType;

  /// No description provided for @ahqTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get ahqTypeExpense;

  /// No description provided for @ahqTypeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get ahqTypeIncome;

  /// No description provided for @ahqTypeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get ahqTypeTransfer;

  /// No description provided for @ahqSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Typed by you'**
  String get ahqSourceManual;

  /// No description provided for @ahqSourceSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get ahqSourceSms;

  /// No description provided for @ahqSourceQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get ahqSourceQuickAdd;

  /// No description provided for @ahqSourceRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get ahqSourceRecurring;

  /// No description provided for @ahqSourceImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get ahqSourceImport;

  /// No description provided for @ahqHasAttachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get ahqHasAttachment;

  /// No description provided for @ahqHasNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get ahqHasNote;

  /// No description provided for @ahqSubLoanRepayment.
  ///
  /// In en, this message translates to:
  /// **'Loan repayment'**
  String get ahqSubLoanRepayment;

  /// No description provided for @ahqSubInvestment.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get ahqSubInvestment;

  /// No description provided for @ahqSubSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get ahqSubSavings;

  /// No description provided for @ahqSubLent.
  ///
  /// In en, this message translates to:
  /// **'Lent'**
  String get ahqSubLent;

  /// No description provided for @ahqSubBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get ahqSubBorrowed;

  /// No description provided for @ahqSubInvestmentReturn.
  ///
  /// In en, this message translates to:
  /// **'Investment return'**
  String get ahqSubInvestmentReturn;

  /// No description provided for @ahqSubLoanReceived.
  ///
  /// In en, this message translates to:
  /// **'Loan received'**
  String get ahqSubLoanReceived;

  /// No description provided for @ahqSubLoanDisbursement.
  ///
  /// In en, this message translates to:
  /// **'Loan disbursement'**
  String get ahqSubLoanDisbursement;

  /// No description provided for @ahqOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get ahqOr;

  /// No description provided for @ahqNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get ahqNone;

  /// No description provided for @ahqRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String ahqRange(String from, String to);

  /// No description provided for @ahqAmountOver.
  ///
  /// In en, this message translates to:
  /// **'over {amount}'**
  String ahqAmountOver(String amount);

  /// No description provided for @ahqAmountUnder.
  ///
  /// In en, this message translates to:
  /// **'under {amount}'**
  String ahqAmountUnder(String amount);

  /// No description provided for @ahqAmountOrMore.
  ///
  /// In en, this message translates to:
  /// **'{amount} or more'**
  String ahqAmountOrMore(String amount);

  /// No description provided for @ahqAmountOrLess.
  ///
  /// In en, this message translates to:
  /// **'{amount} or less'**
  String ahqAmountOrLess(String amount);

  /// No description provided for @ahqDateThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get ahqDateThisMonth;

  /// No description provided for @ahqDateLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get ahqDateLastMonth;

  /// No description provided for @ahqDateThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get ahqDateThisYear;

  /// No description provided for @ahqDateLastYear.
  ///
  /// In en, this message translates to:
  /// **'Last year'**
  String get ahqDateLastYear;

  /// No description provided for @ahqDateLastDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Last day} other{Last {n} days}}'**
  String ahqDateLastDays(int n);

  /// No description provided for @ahqDateAfter.
  ///
  /// In en, this message translates to:
  /// **'After {date}'**
  String ahqDateAfter(String date);

  /// No description provided for @ahqDateBefore.
  ///
  /// In en, this message translates to:
  /// **'Before {date}'**
  String ahqDateBefore(String date);

  /// No description provided for @ahqDateFrom.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String ahqDateFrom(String date);

  /// No description provided for @ahqDateUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {date}'**
  String ahqDateUntil(String date);

  /// No description provided for @ahqRbTransactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get ahqRbTransactions;

  /// No description provided for @ahqRbExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get ahqRbExpenses;

  /// No description provided for @ahqRbIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get ahqRbIncome;

  /// No description provided for @ahqRbTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get ahqRbTransfers;

  /// No description provided for @ahqRbAmountIs.
  ///
  /// In en, this message translates to:
  /// **'of {amount}'**
  String ahqRbAmountIs(String amount);

  /// No description provided for @ahqRbIn.
  ///
  /// In en, this message translates to:
  /// **'in {names}'**
  String ahqRbIn(String names);

  /// No description provided for @ahqRbNotIn.
  ///
  /// In en, this message translates to:
  /// **'not in {names}'**
  String ahqRbNotIn(String names);

  /// No description provided for @ahqRbFrom.
  ///
  /// In en, this message translates to:
  /// **'from {names}'**
  String ahqRbFrom(String names);

  /// No description provided for @ahqRbNotFrom.
  ///
  /// In en, this message translates to:
  /// **'not from {names}'**
  String ahqRbNotFrom(String names);

  /// No description provided for @ahqRbTagged.
  ///
  /// In en, this message translates to:
  /// **'tagged {tags}'**
  String ahqRbTagged(String tags);

  /// No description provided for @ahqRbNotTagged.
  ///
  /// In en, this message translates to:
  /// **'not tagged {tags}'**
  String ahqRbNotTagged(String tags);

  /// No description provided for @ahqRbNoTags.
  ///
  /// In en, this message translates to:
  /// **'with no tags'**
  String get ahqRbNoTags;

  /// No description provided for @ahqRbHasTags.
  ///
  /// In en, this message translates to:
  /// **'with tags'**
  String get ahqRbHasTags;

  /// No description provided for @ahqRbWithAttachment.
  ///
  /// In en, this message translates to:
  /// **'with an attachment'**
  String get ahqRbWithAttachment;

  /// No description provided for @ahqRbWithoutAttachment.
  ///
  /// In en, this message translates to:
  /// **'without an attachment'**
  String get ahqRbWithoutAttachment;

  /// No description provided for @ahqRbWithNote.
  ///
  /// In en, this message translates to:
  /// **'with a note'**
  String get ahqRbWithNote;

  /// No description provided for @ahqRbWithoutNote.
  ///
  /// In en, this message translates to:
  /// **'without a note'**
  String get ahqRbWithoutNote;

  /// No description provided for @ahqRbSms.
  ///
  /// In en, this message translates to:
  /// **'from SMS'**
  String get ahqRbSms;

  /// No description provided for @ahqRbManual.
  ///
  /// In en, this message translates to:
  /// **'typed by you'**
  String get ahqRbManual;

  /// No description provided for @ahqRbQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'from Quick Add'**
  String get ahqRbQuickAdd;

  /// No description provided for @ahqRbRecurring.
  ///
  /// In en, this message translates to:
  /// **'from recurring'**
  String get ahqRbRecurring;

  /// No description provided for @ahqRbImported.
  ///
  /// In en, this message translates to:
  /// **'imported'**
  String get ahqRbImported;

  /// No description provided for @ahqRbNot.
  ///
  /// In en, this message translates to:
  /// **'not {text}'**
  String ahqRbNot(String text);

  /// No description provided for @ahqRbWords.
  ///
  /// In en, this message translates to:
  /// **'with “{text}” in the title or note'**
  String ahqRbWords(String text);

  /// No description provided for @ahqRbNoWords.
  ///
  /// In en, this message translates to:
  /// **'without “{text}” in the title or note'**
  String ahqRbNoWords(String text);

  /// No description provided for @ahqRbKind.
  ///
  /// In en, this message translates to:
  /// **'that are {kind}'**
  String ahqRbKind(String kind);

  /// No description provided for @ahqRbDateIn.
  ///
  /// In en, this message translates to:
  /// **'in {date}'**
  String ahqRbDateIn(String date);

  /// No description provided for @ahqRbDateOn.
  ///
  /// In en, this message translates to:
  /// **'on {date}'**
  String ahqRbDateOn(String date);

  /// No description provided for @ahqRbDateRange.
  ///
  /// In en, this message translates to:
  /// **'from {date}'**
  String ahqRbDateRange(String date);

  /// No description provided for @ahqRbNotGroup.
  ///
  /// In en, this message translates to:
  /// **'not ({text})'**
  String ahqRbNotGroup(String text);

  /// No description provided for @ahqErrCloseBracket.
  ///
  /// In en, this message translates to:
  /// **'Missing closing bracket'**
  String get ahqErrCloseBracket;

  /// No description provided for @ahqErrCloseBracketAfter.
  ///
  /// In en, this message translates to:
  /// **'Missing closing bracket. Add ) after {token}.'**
  String ahqErrCloseBracketAfter(String token);

  /// No description provided for @ahqErrOpenBracket.
  ///
  /// In en, this message translates to:
  /// **'Missing opening bracket'**
  String get ahqErrOpenBracket;

  /// No description provided for @ahqErrField.
  ///
  /// In en, this message translates to:
  /// **'Unknown field “{name}”. Did you mean {suggestion}?'**
  String ahqErrField(String name, String suggestion);

  /// No description provided for @ahqErrFieldPlain.
  ///
  /// In en, this message translates to:
  /// **'Unknown field “{name}”.'**
  String ahqErrFieldPlain(String name);

  /// No description provided for @ahqErrAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount needs a number, like amount:>500'**
  String get ahqErrAmount;

  /// No description provided for @ahqErrDate.
  ///
  /// In en, this message translates to:
  /// **'Date needs a year, month or day, like date:2026-03'**
  String get ahqErrDate;

  /// No description provided for @ahqErrValue.
  ///
  /// In en, this message translates to:
  /// **'No {field} called “{name}”'**
  String ahqErrValue(String field, String name);

  /// No description provided for @ahqErrValueDid.
  ///
  /// In en, this message translates to:
  /// **'No {field} called “{name}”. Did you mean {suggestion}?'**
  String ahqErrValueDid(String field, String name, String suggestion);

  /// No description provided for @ahqErrOr.
  ///
  /// In en, this message translates to:
  /// **'OR needs something on both sides.'**
  String get ahqErrOr;

  /// No description provided for @ahqErrEmptyGroup.
  ///
  /// In en, this message translates to:
  /// **'Add a filter between the brackets.'**
  String get ahqErrEmptyGroup;

  /// No description provided for @ahqErrBadToken.
  ///
  /// In en, this message translates to:
  /// **'Can\'t read “{text}”.'**
  String ahqErrBadToken(String text);

  /// No description provided for @ahqUntagged.
  ///
  /// In en, this message translates to:
  /// **'Untagged'**
  String get ahqUntagged;

  /// No description provided for @ahqNoCategory.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get ahqNoCategory;

  /// No description provided for @ahqOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get ahqOther;

  /// No description provided for @ahqUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get ahqUnknown;

  /// No description provided for @ahfTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get ahfTitle;

  /// No description provided for @ahfNoFilters.
  ///
  /// In en, this message translates to:
  /// **'No filters yet'**
  String get ahfNoFilters;

  /// No description provided for @ahfFilterOne.
  ///
  /// In en, this message translates to:
  /// **'filter'**
  String get ahfFilterOne;

  /// No description provided for @ahfFilterMany.
  ///
  /// In en, this message translates to:
  /// **'filters'**
  String get ahfFilterMany;

  /// No description provided for @ahfClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get ahfClearAll;

  /// No description provided for @ahfCleared.
  ///
  /// In en, this message translates to:
  /// **'Filters cleared'**
  String get ahfCleared;

  /// No description provided for @ahfUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get ahfUndo;

  /// No description provided for @ahfPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Type a filter or pick a field'**
  String get ahfPlaceholder;

  /// No description provided for @ahfPlaceholderFocused.
  ///
  /// In en, this message translates to:
  /// **'Type a field, like category'**
  String get ahfPlaceholderFocused;

  /// No description provided for @ahfImplicitNote.
  ///
  /// In en, this message translates to:
  /// **'\"and\" is read before \"or\". The dashed box shows how the app groups this. Add brackets to change it.'**
  String get ahfImplicitNote;

  /// No description provided for @ahfAddFilter.
  ///
  /// In en, this message translates to:
  /// **'Add a filter'**
  String get ahfAddFilter;

  /// No description provided for @ahfPlainWords.
  ///
  /// In en, this message translates to:
  /// **'In plain words'**
  String get ahfPlainWords;

  /// No description provided for @ahfTryOne.
  ///
  /// In en, this message translates to:
  /// **'Try one'**
  String get ahfTryOne;

  /// No description provided for @ahfExFood.
  ///
  /// In en, this message translates to:
  /// **'Food over ₹500 this year'**
  String get ahfExFood;

  /// No description provided for @ahfExAttachment.
  ///
  /// In en, this message translates to:
  /// **'Has attachment'**
  String get ahfExAttachment;

  /// No description provided for @ahfExUntagged.
  ///
  /// In en, this message translates to:
  /// **'Untagged expenses'**
  String get ahfExUntagged;

  /// No description provided for @ahfExCard.
  ///
  /// In en, this message translates to:
  /// **'Card spends last month'**
  String get ahfExCard;

  /// No description provided for @ahfShowN.
  ///
  /// In en, this message translates to:
  /// **'Show {n} transactions'**
  String ahfShowN(int n);

  /// No description provided for @ahfShowCounting.
  ///
  /// In en, this message translates to:
  /// **'Show transactions'**
  String get ahfShowCounting;

  /// No description provided for @ahfNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No transactions match'**
  String get ahfNoMatch;

  /// No description provided for @ahfDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get ahfDone;

  /// No description provided for @ahfHintType.
  ///
  /// In en, this message translates to:
  /// **'Expense, income or transfer'**
  String get ahfHintType;

  /// No description provided for @ahfHintAmount.
  ///
  /// In en, this message translates to:
  /// **'Over, under or between amounts'**
  String get ahfHintAmount;

  /// No description provided for @ahfHintCategory.
  ///
  /// In en, this message translates to:
  /// **'Your categories'**
  String get ahfHintCategory;

  /// No description provided for @ahfHintAccount.
  ///
  /// In en, this message translates to:
  /// **'Where the money moved'**
  String get ahfHintAccount;

  /// No description provided for @ahfHintTag.
  ///
  /// In en, this message translates to:
  /// **'Your tags, or no tags'**
  String get ahfHintTag;

  /// No description provided for @ahfHintDate.
  ///
  /// In en, this message translates to:
  /// **'This month, a year or any range'**
  String get ahfHintDate;

  /// No description provided for @ahfHintHas.
  ///
  /// In en, this message translates to:
  /// **'Attachment or note'**
  String get ahfHintHas;

  /// No description provided for @ahfHintSource.
  ///
  /// In en, this message translates to:
  /// **'Typed, SMS, Quick Add and more'**
  String get ahfHintSource;

  /// No description provided for @ahfHintWords.
  ///
  /// In en, this message translates to:
  /// **'Words in the title or note'**
  String get ahfHintWords;

  /// No description provided for @ahfFilterBy.
  ///
  /// In en, this message translates to:
  /// **'Filter by'**
  String get ahfFilterBy;

  /// No description provided for @ahfIs.
  ///
  /// In en, this message translates to:
  /// **'is'**
  String get ahfIs;

  /// No description provided for @ahfIsNot.
  ///
  /// In en, this message translates to:
  /// **'is not'**
  String get ahfIsNot;

  /// No description provided for @ahfAddFilterBtn.
  ///
  /// In en, this message translates to:
  /// **'Add filter'**
  String get ahfAddFilterBtn;

  /// No description provided for @ahfAddFilterN.
  ///
  /// In en, this message translates to:
  /// **'Add filter · {n} selected'**
  String ahfAddFilterN(int n);

  /// No description provided for @ahfPickMany.
  ///
  /// In en, this message translates to:
  /// **'Pick more than one to match any of them.'**
  String get ahfPickMany;

  /// No description provided for @ahfOver.
  ///
  /// In en, this message translates to:
  /// **'Over'**
  String get ahfOver;

  /// No description provided for @ahfUnder.
  ///
  /// In en, this message translates to:
  /// **'Under'**
  String get ahfUnder;

  /// No description provided for @ahfBetween.
  ///
  /// In en, this message translates to:
  /// **'Between'**
  String get ahfBetween;

  /// No description provided for @ahfAmountIs.
  ///
  /// In en, this message translates to:
  /// **'Is'**
  String get ahfAmountIs;

  /// No description provided for @ahfAmountNote.
  ///
  /// In en, this message translates to:
  /// **'The amount without the plus or minus sign.'**
  String get ahfAmountNote;

  /// No description provided for @ahfFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get ahfFrom;

  /// No description provided for @ahfTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get ahfTo;

  /// No description provided for @ahfSearchCategories.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get ahfSearchCategories;

  /// No description provided for @ahfSearchAccounts.
  ///
  /// In en, this message translates to:
  /// **'Search accounts'**
  String get ahfSearchAccounts;

  /// No description provided for @ahfSearchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags'**
  String get ahfSearchTags;

  /// No description provided for @ahfHasNoTags.
  ///
  /// In en, this message translates to:
  /// **'Has no tags'**
  String get ahfHasNoTags;

  /// No description provided for @ahfNothingFound.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get ahfNothingFound;

  /// No description provided for @ahfDateQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get ahfDateQuick;

  /// No description provided for @ahfDateLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get ahfDateLast30;

  /// No description provided for @ahfDateMonthYear.
  ///
  /// In en, this message translates to:
  /// **'A month or a year'**
  String get ahfDateMonthYear;

  /// No description provided for @ahfAllOfYear.
  ///
  /// In en, this message translates to:
  /// **'All of {year}'**
  String ahfAllOfYear(String year);

  /// No description provided for @ahfDateCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom range'**
  String get ahfDateCustom;

  /// No description provided for @ahfDateCustomHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a start and end date'**
  String get ahfDateCustomHint;

  /// No description provided for @ahfSrcNote.
  ///
  /// In en, this message translates to:
  /// **'Recurring includes loan EMIs. Import is CSV or a Kuber file.'**
  String get ahfSrcNote;

  /// No description provided for @ahfWordsNote.
  ///
  /// In en, this message translates to:
  /// **'Searches the title and the note. Not case sensitive.'**
  String get ahfWordsNote;

  /// No description provided for @ahfWordsHint.
  ///
  /// In en, this message translates to:
  /// **'Like swiggy'**
  String get ahfWordsHint;

  /// No description provided for @ahfTypeItLike.
  ///
  /// In en, this message translates to:
  /// **'Type it like'**
  String get ahfTypeItLike;

  /// No description provided for @ahfInfo1.
  ///
  /// In en, this message translates to:
  /// **'Type in the box, or pick a field under it. Both add to the same box, where the cursor is.'**
  String get ahfInfo1;

  /// No description provided for @ahfInfo2.
  ///
  /// In en, this message translates to:
  /// **'Tap and between two filters to make it or. A shaded box shows what goes together.'**
  String get ahfInfo2;

  /// No description provided for @ahfInfo3.
  ///
  /// In en, this message translates to:
  /// **'The bar has ( ), and, or and not. Brackets show as a box inside a box.'**
  String get ahfInfo3;

  /// No description provided for @ahfHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How to type a filter'**
  String get ahfHowTitle;

  /// No description provided for @ahfSyn1.
  ///
  /// In en, this message translates to:
  /// **'A field and a value'**
  String get ahfSyn1;

  /// No description provided for @ahfSyn2.
  ///
  /// In en, this message translates to:
  /// **'Either value: food or travel'**
  String get ahfSyn2;

  /// No description provided for @ahfSyn3.
  ///
  /// In en, this message translates to:
  /// **'Over an amount. Use < for under, or 500..2000 for between'**
  String get ahfSyn3;

  /// No description provided for @ahfSyn4.
  ///
  /// In en, this message translates to:
  /// **'A year, a month or a day'**
  String get ahfSyn4;

  /// No description provided for @ahfSyn5.
  ///
  /// In en, this message translates to:
  /// **'Words in the title or note'**
  String get ahfSyn5;

  /// No description provided for @ahfSyn6.
  ///
  /// In en, this message translates to:
  /// **'Both, or either. \"and\" is read before \"or\"'**
  String get ahfSyn6;

  /// No description provided for @ahfSyn7.
  ///
  /// In en, this message translates to:
  /// **'Group filters together'**
  String get ahfSyn7;

  /// No description provided for @ahfSyn8.
  ///
  /// In en, this message translates to:
  /// **'Leave these out. You can also type -tag:trip'**
  String get ahfSyn8;

  /// No description provided for @ahfDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get ahfDiscardTitle;

  /// No description provided for @ahfDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Your changes to the filter have not been applied.'**
  String get ahfDiscardBody;

  /// No description provided for @ahfKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get ahfKeepEditing;

  /// No description provided for @ahfDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get ahfDiscard;

  /// No description provided for @ahfTokenSemantics.
  ///
  /// In en, this message translates to:
  /// **'{text}, double tap to edit'**
  String ahfTokenSemantics(String text);

  /// No description provided for @ahfTokenInvalidSemantics.
  ///
  /// In en, this message translates to:
  /// **'{text}, not valid, double tap to edit'**
  String ahfTokenInvalidSemantics(String text);

  /// No description provided for @ahfJoinerSemantics.
  ///
  /// In en, this message translates to:
  /// **'{word}, double tap to change to {other}'**
  String ahfJoinerSemantics(String word, String other);

  /// No description provided for @ahfBoxSemantics.
  ///
  /// In en, this message translates to:
  /// **'Group of {n} filters'**
  String ahfBoxSemantics(int n);

  /// No description provided for @ahfBracketOpenSemantics.
  ///
  /// In en, this message translates to:
  /// **'Opening bracket'**
  String get ahfBracketOpenSemantics;

  /// No description provided for @ahfBracketCloseSemantics.
  ///
  /// In en, this message translates to:
  /// **'Closing bracket'**
  String get ahfBracketCloseSemantics;

  /// No description provided for @ahfGhostBracketSemantics.
  ///
  /// In en, this message translates to:
  /// **'Closing bracket goes here'**
  String get ahfGhostBracketSemantics;

  /// No description provided for @ahfOpOpenSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open bracket'**
  String get ahfOpOpenSemantics;

  /// No description provided for @ahfOpCloseSemantics.
  ///
  /// In en, this message translates to:
  /// **'Close bracket'**
  String get ahfOpCloseSemantics;

  /// No description provided for @ahfHideKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Hide keyboard'**
  String get ahfHideKeyboard;

  /// No description provided for @ahfCountSemantics.
  ///
  /// In en, this message translates to:
  /// **'{n} filters'**
  String ahfCountSemantics(int n);

  /// No description provided for @ahdViewTxns.
  ///
  /// In en, this message translates to:
  /// **'View transactions'**
  String get ahdViewTxns;

  /// No description provided for @ahdOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{pct} of total'**
  String ahdOfTotal(String pct);

  /// No description provided for @ahfSugFields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get ahfSugFields;

  /// No description provided for @ahfSugValues.
  ///
  /// In en, this message translates to:
  /// **'Values'**
  String get ahfSugValues;

  /// No description provided for @ahfSugCategories.
  ///
  /// In en, this message translates to:
  /// **'Your categories'**
  String get ahfSugCategories;

  /// No description provided for @ahfSugAccounts.
  ///
  /// In en, this message translates to:
  /// **'Your accounts'**
  String get ahfSugAccounts;

  /// No description provided for @ahfSugTags.
  ///
  /// In en, this message translates to:
  /// **'Your tags'**
  String get ahfSugTags;

  /// No description provided for @ahfKindField.
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get ahfKindField;

  /// No description provided for @ahfKindValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get ahfKindValue;

  /// No description provided for @ahfSugWords.
  ///
  /// In en, this message translates to:
  /// **'Search \"{q}\" in titles and notes'**
  String ahfSugWords(String q);

  /// No description provided for @ahfHowUse.
  ///
  /// In en, this message translates to:
  /// **'How to use'**
  String get ahfHowUse;

  /// No description provided for @ahfSynEq.
  ///
  /// In en, this message translates to:
  /// **': and = both work'**
  String get ahfSynEq;

  /// No description provided for @ahfHowCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare amounts and dates'**
  String get ahfHowCompare;

  /// No description provided for @ahfSynGt.
  ///
  /// In en, this message translates to:
  /// **'Over 500'**
  String get ahfSynGt;

  /// No description provided for @ahfSynLt.
  ///
  /// In en, this message translates to:
  /// **'Under 500'**
  String get ahfSynLt;

  /// No description provided for @ahfSynGte.
  ///
  /// In en, this message translates to:
  /// **'500 or more'**
  String get ahfSynGte;

  /// No description provided for @ahfSynLte.
  ///
  /// In en, this message translates to:
  /// **'500 or less'**
  String get ahfSynLte;

  /// No description provided for @ahfSynExact.
  ///
  /// In en, this message translates to:
  /// **'Exactly 500'**
  String get ahfSynExact;

  /// No description provided for @ahfSynRange.
  ///
  /// In en, this message translates to:
  /// **'Between 500 and 2,000'**
  String get ahfSynRange;

  /// No description provided for @ahfSynDateAfter.
  ///
  /// In en, this message translates to:
  /// **'After March 2026'**
  String get ahfSynDateAfter;

  /// No description provided for @ahfHowCombine.
  ///
  /// In en, this message translates to:
  /// **'Combine filters'**
  String get ahfHowCombine;

  /// No description provided for @ahfSynAnd.
  ///
  /// In en, this message translates to:
  /// **'Both must match. A space also means and'**
  String get ahfSynAnd;

  /// No description provided for @ahfSynOr.
  ///
  /// In en, this message translates to:
  /// **'Either one can match'**
  String get ahfSynOr;

  /// No description provided for @ahfSynBrackets.
  ///
  /// In en, this message translates to:
  /// **'Brackets are read first'**
  String get ahfSynBrackets;

  /// No description provided for @ahfSynOrder.
  ///
  /// In en, this message translates to:
  /// **'\"and\" is read before \"or\": a and b or c means (a and b) or c'**
  String get ahfSynOrder;

  /// No description provided for @ahfHowFields.
  ///
  /// In en, this message translates to:
  /// **'Fields you can use'**
  String get ahfHowFields;

  /// No description provided for @ahfHowBasics.
  ///
  /// In en, this message translates to:
  /// **'The basics'**
  String get ahfHowBasics;

  /// No description provided for @ahdStartFresh.
  ///
  /// In en, this message translates to:
  /// **'Start fresh'**
  String get ahdStartFresh;

  /// No description provided for @ahdStartedFresh.
  ///
  /// In en, this message translates to:
  /// **'Started a fresh dashboard'**
  String get ahdStartedFresh;

  /// No description provided for @ahExCatOver.
  ///
  /// In en, this message translates to:
  /// **'{category} over {amount} this year'**
  String ahExCatOver(String category, String amount);

  /// No description provided for @ahExCatByMonth.
  ///
  /// In en, this message translates to:
  /// **'{category} in {year} by month'**
  String ahExCatByMonth(String category, String year);

  /// No description provided for @acctSecCards.
  ///
  /// In en, this message translates to:
  /// **'Credit cards'**
  String get acctSecCards;

  /// No description provided for @acctSecOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get acctSecOther;

  /// No description provided for @ahdDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get ahdDay;

  /// No description provided for @ahdChartHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get ahdChartHeatmap;

  /// No description provided for @ahdChartStacked.
  ///
  /// In en, this message translates to:
  /// **'Stacked bars'**
  String get ahdChartStacked;

  /// No description provided for @ahdChartLines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get ahdChartLines;

  /// No description provided for @ahdCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get ahdCompare;

  /// No description provided for @ahdCompareNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get ahdCompareNone;

  /// No description provided for @ahdCompareHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 3. Bars stack them by month, the line draws one line each.'**
  String get ahdCompareHint;

  /// No description provided for @ahdHeatmapNote.
  ///
  /// In en, this message translates to:
  /// **'One square per day. Darker means more.'**
  String get ahdHeatmapNote;

  /// No description provided for @ahdLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get ahdLess;

  /// No description provided for @ahdMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get ahdMore;

  /// No description provided for @pathSheetShowRemaining.
  ///
  /// In en, this message translates to:
  /// **'Show remaining {n} pages'**
  String pathSheetShowRemaining(String n);

  /// No description provided for @pathSheetShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer pages'**
  String get pathSheetShowFewer;

  /// No description provided for @pathSheetExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand'**
  String get pathSheetExpand;

  /// No description provided for @pathSheetCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get pathSheetCollapse;

  /// No description provided for @motionTitle.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get motionTitle;

  /// No description provided for @motionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How much Kuber moves when you tap, swipe or open things'**
  String get motionSubtitle;

  /// No description provided for @motionPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the card to feel this level'**
  String get motionPreviewHint;

  /// No description provided for @motionAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get motionAuto;

  /// No description provided for @motionExpressive.
  ///
  /// In en, this message translates to:
  /// **'Expressive'**
  String get motionExpressive;

  /// No description provided for @motionSubtle.
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get motionSubtle;

  /// No description provided for @motionOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get motionOff;

  /// No description provided for @motionAutoExpressive.
  ///
  /// In en, this message translates to:
  /// **'Using Expressive on this phone'**
  String get motionAutoExpressive;

  /// No description provided for @motionAutoSubtle.
  ///
  /// In en, this message translates to:
  /// **'Using Subtle: this phone has under 4 GB of RAM'**
  String get motionAutoSubtle;

  /// No description provided for @motionAutoOff.
  ///
  /// In en, this message translates to:
  /// **'Using Off: Remove animations is on'**
  String get motionAutoOff;

  /// No description provided for @motionExpressiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Springy and fluid. The full experience.'**
  String get motionExpressiveDesc;

  /// No description provided for @motionSubtleDesc.
  ///
  /// In en, this message translates to:
  /// **'Short fades and small moves. No bounce.'**
  String get motionSubtleDesc;

  /// No description provided for @motionOffDesc.
  ///
  /// In en, this message translates to:
  /// **'No movement. Things change with a quick fade.'**
  String get motionOffDesc;

  /// No description provided for @motionPhoneNote.
  ///
  /// In en, this message translates to:
  /// **'Remove animations is on in your phone settings, so Kuber uses Off.'**
  String get motionPhoneNote;

  /// No description provided for @motionOpenPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open phone settings'**
  String get motionOpenPhoneSettings;

  /// No description provided for @motionValueAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto ({level})'**
  String motionValueAuto(String level);

  /// No description provided for @motionValuePhone.
  ///
  /// In en, this message translates to:
  /// **'Off (phone setting)'**
  String get motionValuePhone;

  /// No description provided for @hapticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get hapticsTitle;

  /// No description provided for @hapticsSub.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on toggles and long presses'**
  String get hapticsSub;

  /// No description provided for @setKwMotion.
  ///
  /// In en, this message translates to:
  /// **'animation animations motion movement bounce fade reduce animations'**
  String get setKwMotion;

  /// No description provided for @setKwHaptics.
  ///
  /// In en, this message translates to:
  /// **'haptics vibration vibrate feedback touch'**
  String get setKwHaptics;

  /// No description provided for @txnSourceLoans.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from loans'**
  String get txnSourceLoans;

  /// No description provided for @txnSourceInvestments.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from investments'**
  String get txnSourceInvestments;

  /// No description provided for @txnSourceRecurring.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from recurring'**
  String get txnSourceRecurring;

  /// No description provided for @txnSourceDeletedLoan.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from a deleted loan'**
  String get txnSourceDeletedLoan;

  /// No description provided for @txnSourceDeletedInvestment.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from a deleted investment'**
  String get txnSourceDeletedInvestment;

  /// No description provided for @txnSourceDeletedRecurring.
  ///
  /// In en, this message translates to:
  /// **'Auto-recorded from a deleted recurring payment'**
  String get txnSourceDeletedRecurring;

  /// No description provided for @txnSourceLink.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String txnSourceLink(String name);

  /// No description provided for @balLabelNet.
  ///
  /// In en, this message translates to:
  /// **'{month} · Net'**
  String balLabelNet(String month);

  /// No description provided for @balLabelExpense.
  ///
  /// In en, this message translates to:
  /// **'{month} · Expense'**
  String balLabelExpense(String month);

  /// No description provided for @balLabelIncome.
  ///
  /// In en, this message translates to:
  /// **'{month} · Income'**
  String balLabelIncome(String month);

  /// No description provided for @balCmpSpendMore.
  ///
  /// In en, this message translates to:
  /// **'Spent {amount} more than last month'**
  String balCmpSpendMore(String amount);

  /// No description provided for @balCmpSpendLess.
  ///
  /// In en, this message translates to:
  /// **'Spent {amount} less than last month'**
  String balCmpSpendLess(String amount);

  /// No description provided for @balCmpEarnMore.
  ///
  /// In en, this message translates to:
  /// **'Earned {amount} more than last month'**
  String balCmpEarnMore(String amount);

  /// No description provided for @balCmpEarnLess.
  ///
  /// In en, this message translates to:
  /// **'Earned {amount} less than last month'**
  String balCmpEarnLess(String amount);

  /// No description provided for @balCmpSame.
  ///
  /// In en, this message translates to:
  /// **'Same as last month'**
  String get balCmpSame;

  /// No description provided for @balCmpFirst.
  ///
  /// In en, this message translates to:
  /// **'First month in Kuber'**
  String get balCmpFirst;

  /// No description provided for @balCmpNoEarnLast.
  ///
  /// In en, this message translates to:
  /// **'No earnings last month'**
  String get balCmpNoEarnLast;

  /// No description provided for @balCmpNoSpendLast.
  ///
  /// In en, this message translates to:
  /// **'No spending last month'**
  String get balCmpNoSpendLast;

  /// No description provided for @balA11yShowExpense.
  ///
  /// In en, this message translates to:
  /// **'Show expense, {amount}'**
  String balA11yShowExpense(String amount);

  /// No description provided for @balA11yShowIncome.
  ///
  /// In en, this message translates to:
  /// **'Show income, {amount}'**
  String balA11yShowIncome(String amount);

  /// No description provided for @chartTitle.
  ///
  /// In en, this message translates to:
  /// **'Income & expense'**
  String get chartTitle;

  /// No description provided for @chartPeriod6m.
  ///
  /// In en, this message translates to:
  /// **'6M'**
  String get chartPeriod6m;

  /// No description provided for @chartPeriod1y.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get chartPeriod1y;

  /// No description provided for @chartPeriod6mSub.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get chartPeriod6mSub;

  /// No description provided for @chartPeriod1ySub.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get chartPeriod1ySub;

  /// No description provided for @chartModeBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get chartModeBar;

  /// No description provided for @chartModeLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get chartModeLine;

  /// No description provided for @chartLegendOrder.
  ///
  /// In en, this message translates to:
  /// **'Higher one on top'**
  String get chartLegendOrder;

  /// No description provided for @chartTipSoFar.
  ///
  /// In en, this message translates to:
  /// **'{monthYear} · so far'**
  String chartTipSoFar(String monthYear);

  /// No description provided for @chartTipSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get chartTipSaved;

  /// No description provided for @chartTipOverspent.
  ///
  /// In en, this message translates to:
  /// **'Overspent'**
  String get chartTipOverspent;

  /// No description provided for @chartTipPace.
  ///
  /// In en, this message translates to:
  /// **'On pace: {amount} spent'**
  String chartTipPace(String amount);

  /// No description provided for @chartTipNoData.
  ///
  /// In en, this message translates to:
  /// **'No income or expense'**
  String get chartTipNoData;

  /// No description provided for @chartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No income or expense yet'**
  String get chartEmptyTitle;

  /// No description provided for @chartEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Months appear here as you add transactions. Transfers are not counted.'**
  String get chartEmptyBody;

  /// No description provided for @chartSingle.
  ///
  /// In en, this message translates to:
  /// **'Only one month so far. Older months show up here.'**
  String get chartSingle;

  /// No description provided for @chartA11yColumn.
  ///
  /// In en, this message translates to:
  /// **'{month}: income {income}, expense {expense}, {kind} {amount}'**
  String chartA11yColumn(
    String month,
    String income,
    String expense,
    String kind,
    String amount,
  );

  /// No description provided for @chartA11yNoData.
  ///
  /// In en, this message translates to:
  /// **'{month}: no income or expense'**
  String chartA11yNoData(String month);

  /// No description provided for @chartA11yOne.
  ///
  /// In en, this message translates to:
  /// **'{month}: {series} {amount}'**
  String chartA11yOne(String month, String series, String amount);

  /// No description provided for @chartBucketDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get chartBucketDay;

  /// No description provided for @chartBucketWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get chartBucketWeek;

  /// No description provided for @chartBucketMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get chartBucketMonth;

  /// No description provided for @chartBucketQuarter.
  ///
  /// In en, this message translates to:
  /// **'Quarter'**
  String get chartBucketQuarter;

  /// No description provided for @chartBucketYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get chartBucketYear;

  /// No description provided for @trialRem3Title.
  ///
  /// In en, this message translates to:
  /// **'3 days left in your Pro trial'**
  String get trialRem3Title;

  /// No description provided for @trialRem3NotifBody.
  ///
  /// In en, this message translates to:
  /// **'Your trial ends on {weekday}, {date}. Nothing is deleted. See what you haven\'t tried yet.'**
  String trialRem3NotifBody(String weekday, String date);

  /// No description provided for @trialLastTitle.
  ///
  /// In en, this message translates to:
  /// **'Last day of your Pro trial'**
  String get trialLastTitle;

  /// No description provided for @trialLastBody.
  ///
  /// In en, this message translates to:
  /// **'Pro features go back to free limits at midnight. Your data stays as it is.'**
  String get trialLastBody;

  /// No description provided for @trialSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Kuber Pro is yours for 14 days'**
  String get trialSheetTitle;

  /// No description provided for @trialSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Every Pro feature is unlocked. No payment needed.'**
  String get trialSheetBody;

  /// No description provided for @trialSheetUntil.
  ///
  /// In en, this message translates to:
  /// **'Free until {date}'**
  String trialSheetUntil(String date);

  /// No description provided for @trialSheetNote.
  ///
  /// In en, this message translates to:
  /// **'When it ends, your data stays. Pro features go back to their free limits.'**
  String get trialSheetNote;

  /// No description provided for @trialSheetOffers.
  ///
  /// In en, this message translates to:
  /// **'What Kuber Pro offers'**
  String get trialSheetOffers;

  /// No description provided for @trialSheetOffersCollapsed.
  ///
  /// In en, this message translates to:
  /// **'What Kuber Pro offers, collapsed'**
  String get trialSheetOffersCollapsed;

  /// No description provided for @trialSheetOffersExpanded.
  ///
  /// In en, this message translates to:
  /// **'What Kuber Pro offers, expanded'**
  String get trialSheetOffersExpanded;

  /// No description provided for @trialSheetCta.
  ///
  /// In en, this message translates to:
  /// **'Start exploring'**
  String get trialSheetCta;

  /// No description provided for @trialSheetSeePro.
  ///
  /// In en, this message translates to:
  /// **'See Kuber Pro'**
  String get trialSheetSeePro;

  /// No description provided for @trialRestoredTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Kuber Pro trial continues'**
  String get trialRestoredTitle;

  /// No description provided for @trialRestoredUntil.
  ///
  /// In en, this message translates to:
  /// **'{n} days left · Free until {date}'**
  String trialRestoredUntil(String n, String date);

  /// No description provided for @trialUsedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your free trial was already used on this phone or backup'**
  String get trialUsedTitle;

  /// No description provided for @trialUsedBody.
  ///
  /// In en, this message translates to:
  /// **'Your data is all here, and Kuber keeps working free.'**
  String get trialUsedBody;

  /// No description provided for @commonNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get commonNotNow;

  /// No description provided for @trialClaimTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim 14 days of Pro, free'**
  String get trialClaimTitle;

  /// No description provided for @trialClaimBody.
  ///
  /// In en, this message translates to:
  /// **'New in Kuber 7.0. Try every Pro feature. No payment, nothing to cancel.'**
  String get trialClaimBody;

  /// No description provided for @trialClaimCta.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get trialClaimCta;

  /// No description provided for @proClaimTitle.
  ///
  /// In en, this message translates to:
  /// **'Try Pro free for 14 days'**
  String get proClaimTitle;

  /// No description provided for @proClaimBody.
  ///
  /// In en, this message translates to:
  /// **'One time, no payment, nothing to cancel.'**
  String get proClaimBody;

  /// No description provided for @proClaimCta.
  ///
  /// In en, this message translates to:
  /// **'Claim 14 days of Pro, free'**
  String get proClaimCta;

  /// No description provided for @proOrPlan.
  ///
  /// In en, this message translates to:
  /// **'Or choose a plan'**
  String get proOrPlan;

  /// No description provided for @trialBadge.
  ///
  /// In en, this message translates to:
  /// **'Pro trial · {n} days left'**
  String trialBadge(String n);

  /// No description provided for @trialBadgeLast.
  ///
  /// In en, this message translates to:
  /// **'Pro trial · last day'**
  String get trialBadgeLast;

  /// No description provided for @trialSuggOverline.
  ///
  /// In en, this message translates to:
  /// **'Pro trial · {n} of 10 tried'**
  String trialSuggOverline(String n);

  /// No description provided for @trialSuggSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get trialSuggSeeAll;

  /// No description provided for @trialDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get trialDismiss;

  /// No description provided for @checklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Try Kuber Pro'**
  String get checklistTitle;

  /// No description provided for @checklistSub.
  ///
  /// In en, this message translates to:
  /// **'{n} of 10 tried · {d} days left'**
  String checklistSub(String n, String d);

  /// No description provided for @checklistHint.
  ///
  /// In en, this message translates to:
  /// **'Each one ticks itself when you use it.'**
  String get checklistHint;

  /// No description provided for @checklistTried.
  ///
  /// In en, this message translates to:
  /// **'Tried · {what}'**
  String checklistTried(String what);

  /// No description provided for @checklistWhere.
  ///
  /// In en, this message translates to:
  /// **'In {place}'**
  String checklistWhere(String place);

  /// No description provided for @checklistTry.
  ///
  /// In en, this message translates to:
  /// **'Try'**
  String get checklistTry;

  /// No description provided for @proTrialStatus.
  ///
  /// In en, this message translates to:
  /// **'Pro trial · {n} days left'**
  String proTrialStatus(String n);

  /// No description provided for @proTrialEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}, {time}'**
  String proTrialEnds(String date, String time);

  /// No description provided for @proTrialTried.
  ///
  /// In en, this message translates to:
  /// **'You\'ve tried {n} of 10 Pro features'**
  String proTrialTried(String n);

  /// No description provided for @proKeepTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro after your trial'**
  String get proKeepTitle;

  /// No description provided for @proKeepBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a plan now or any time before {date}. Pro starts when you buy, and the rest of the trial ends then.'**
  String proKeepBody(String date);

  /// No description provided for @proKeepCta.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro · {plan} {price}'**
  String proKeepCta(String plan, String price);

  /// No description provided for @proKeepNote.
  ///
  /// In en, this message translates to:
  /// **'Managed by Google Play. Nothing is charged unless you pick a plan.'**
  String get proKeepNote;

  /// No description provided for @trialFeatAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get trialFeatAsk;

  /// No description provided for @trialFeatSms.
  ///
  /// In en, this message translates to:
  /// **'Import from SMS'**
  String get trialFeatSms;

  /// No description provided for @trialFeatDash.
  ///
  /// In en, this message translates to:
  /// **'Custom dashboards'**
  String get trialFeatDash;

  /// No description provided for @trialFeatRem.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get trialFeatRem;

  /// No description provided for @trialFeatTheme.
  ///
  /// In en, this message translates to:
  /// **'Every theme'**
  String get trialFeatTheme;

  /// No description provided for @trialFeatNotes.
  ///
  /// In en, this message translates to:
  /// **'Kuber Notes'**
  String get trialFeatNotes;

  /// No description provided for @trialFeatAdv.
  ///
  /// In en, this message translates to:
  /// **'Advanced analytics'**
  String get trialFeatAdv;

  /// No description provided for @trialFeatBackup.
  ///
  /// In en, this message translates to:
  /// **'Automatic backups'**
  String get trialFeatBackup;

  /// No description provided for @trialFeatCards.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards'**
  String get trialFeatCards;

  /// No description provided for @trialFeatCurrency.
  ///
  /// In en, this message translates to:
  /// **'Multi-currency'**
  String get trialFeatCurrency;

  /// No description provided for @trialPlaceHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get trialPlaceHome;

  /// No description provided for @trialPlaceHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get trialPlaceHistory;

  /// No description provided for @trialPlaceAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get trialPlaceAnalytics;

  /// No description provided for @trialPlaceMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get trialPlaceMore;

  /// No description provided for @trialPlaceSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get trialPlaceSettings;

  /// No description provided for @trialPlaceAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get trialPlaceAccounts;

  /// No description provided for @trialPlaceLook.
  ///
  /// In en, this message translates to:
  /// **'Look and feel'**
  String get trialPlaceLook;

  /// No description provided for @trialUsedAsk.
  ///
  /// In en, this message translates to:
  /// **'question asked'**
  String get trialUsedAsk;

  /// No description provided for @trialUsedSms.
  ///
  /// In en, this message translates to:
  /// **'SMS imported'**
  String get trialUsedSms;

  /// No description provided for @trialUsedDash.
  ///
  /// In en, this message translates to:
  /// **'dashboard built'**
  String get trialUsedDash;

  /// No description provided for @trialUsedRem.
  ///
  /// In en, this message translates to:
  /// **'reminder set'**
  String get trialUsedRem;

  /// No description provided for @trialUsedTheme.
  ///
  /// In en, this message translates to:
  /// **'theme applied'**
  String get trialUsedTheme;

  /// No description provided for @trialUsedNotes.
  ///
  /// In en, this message translates to:
  /// **'note written'**
  String get trialUsedNotes;

  /// No description provided for @trialUsedAdv.
  ///
  /// In en, this message translates to:
  /// **'opened'**
  String get trialUsedAdv;

  /// No description provided for @trialUsedBackup.
  ///
  /// In en, this message translates to:
  /// **'backup made'**
  String get trialUsedBackup;

  /// No description provided for @trialUsedCards.
  ///
  /// In en, this message translates to:
  /// **'card added'**
  String get trialUsedCards;

  /// No description provided for @trialUsedCurrency.
  ///
  /// In en, this message translates to:
  /// **'currency added'**
  String get trialUsedCurrency;

  /// No description provided for @trialSuggAskTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber anything'**
  String get trialSuggAskTitle;

  /// No description provided for @trialSuggAskBody.
  ///
  /// In en, this message translates to:
  /// **'Ask about your spending in plain words, as often as you like.'**
  String get trialSuggAskBody;

  /// No description provided for @trialSuggAskCta.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get trialSuggAskCta;

  /// No description provided for @trialSuggSmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import your bank SMS'**
  String get trialSuggSmsTitle;

  /// No description provided for @trialSuggSmsBody.
  ///
  /// In en, this message translates to:
  /// **'Pro reads every bank SMS on this phone, with no weekly limit.'**
  String get trialSuggSmsBody;

  /// No description provided for @trialSuggSmsCta.
  ///
  /// In en, this message translates to:
  /// **'Import now'**
  String get trialSuggSmsCta;

  /// No description provided for @trialSuggDashTitle.
  ///
  /// In en, this message translates to:
  /// **'Build a dashboard'**
  String get trialSuggDashTitle;

  /// No description provided for @trialSuggDashBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the charts you care about and keep them on one page.'**
  String get trialSuggDashBody;

  /// No description provided for @trialSuggDashCta.
  ///
  /// In en, this message translates to:
  /// **'Build one'**
  String get trialSuggDashCta;

  /// No description provided for @trialSuggRemTitle.
  ///
  /// In en, this message translates to:
  /// **'Set a bill reminder'**
  String get trialSuggRemTitle;

  /// No description provided for @trialSuggRemBody.
  ///
  /// In en, this message translates to:
  /// **'Get a nudge before rent, EMIs and bills are due.'**
  String get trialSuggRemBody;

  /// No description provided for @trialSuggRemCta.
  ///
  /// In en, this message translates to:
  /// **'Set one'**
  String get trialSuggRemCta;

  /// No description provided for @trialSuggThemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Try a new theme'**
  String get trialSuggThemeTitle;

  /// No description provided for @trialSuggThemeBody.
  ///
  /// In en, this message translates to:
  /// **'Pick from all 16 accents and every theme.'**
  String get trialSuggThemeBody;

  /// No description provided for @trialSuggThemeCta.
  ///
  /// In en, this message translates to:
  /// **'See themes'**
  String get trialSuggThemeCta;

  /// No description provided for @trialSuggNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Write a Kuber Note'**
  String get trialSuggNotesTitle;

  /// No description provided for @trialSuggNotesBody.
  ///
  /// In en, this message translates to:
  /// **'Quick sums and lists, with no note limit.'**
  String get trialSuggNotesBody;

  /// No description provided for @trialSuggNotesCta.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get trialSuggNotesCta;

  /// No description provided for @trialSuggAdvTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Advanced analytics'**
  String get trialSuggAdvTitle;

  /// No description provided for @trialSuggAdvBody.
  ///
  /// In en, this message translates to:
  /// **'See trends, filters and your money health score.'**
  String get trialSuggAdvBody;

  /// No description provided for @trialSuggAdvCta.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get trialSuggAdvCta;

  /// No description provided for @trialSuggBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic backups'**
  String get trialSuggBackupTitle;

  /// No description provided for @trialSuggBackupBody.
  ///
  /// In en, this message translates to:
  /// **'Kuber saves a backup every day to a folder you choose.'**
  String get trialSuggBackupBody;

  /// No description provided for @trialSuggBackupCta.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get trialSuggBackupCta;

  /// No description provided for @trialSuggCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your cards'**
  String get trialSuggCardsTitle;

  /// No description provided for @trialSuggCardsBody.
  ///
  /// In en, this message translates to:
  /// **'Keep card limits and bill dates in one place. Pro has no 2-card limit.'**
  String get trialSuggCardsBody;

  /// No description provided for @trialSuggCardsCta.
  ///
  /// In en, this message translates to:
  /// **'Add a card'**
  String get trialSuggCardsCta;

  /// No description provided for @trialSuggCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add another currency'**
  String get trialSuggCurrencyTitle;

  /// No description provided for @trialSuggCurrencyBody.
  ///
  /// In en, this message translates to:
  /// **'Track a USD or AED account next to your rupee ones.'**
  String get trialSuggCurrencyBody;

  /// No description provided for @trialSuggCurrencyCta.
  ///
  /// In en, this message translates to:
  /// **'Add one'**
  String get trialSuggCurrencyCta;

  /// No description provided for @trialRem3CardBody.
  ///
  /// In en, this message translates to:
  /// **'Your trial ends on {date}. {n} Pro features are still to try.'**
  String trialRem3CardBody(String date, String n);

  /// No description provided for @trialKeepPro.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro'**
  String get trialKeepPro;

  /// No description provided for @trialEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Pro trial has ended'**
  String get trialEndTitle;

  /// No description provided for @trialEndBody.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what you did with Pro in 14 days.'**
  String get trialEndBody;

  /// No description provided for @trialEndStatSms.
  ///
  /// In en, this message translates to:
  /// **'SMS imported'**
  String get trialEndStatSms;

  /// No description provided for @trialEndStatDash.
  ///
  /// In en, this message translates to:
  /// **'dashboards built'**
  String get trialEndStatDash;

  /// No description provided for @trialEndStatAsk.
  ///
  /// In en, this message translates to:
  /// **'questions to Ask Kuber'**
  String get trialEndStatAsk;

  /// No description provided for @trialEndStatNotes.
  ///
  /// In en, this message translates to:
  /// **'notes written'**
  String get trialEndStatNotes;

  /// No description provided for @trialEndStatRem.
  ///
  /// In en, this message translates to:
  /// **'reminders set'**
  String get trialEndStatRem;

  /// No description provided for @trialEndStatBackup.
  ///
  /// In en, this message translates to:
  /// **'backups made'**
  String get trialEndStatBackup;

  /// No description provided for @trialEndLimits.
  ///
  /// In en, this message translates to:
  /// **'Back to free limits'**
  String get trialEndLimits;

  /// No description provided for @trialEndKept.
  ///
  /// In en, this message translates to:
  /// **'Your dashboards, notes and imported transactions are all kept. Pro features work again the moment you get Pro.'**
  String get trialEndKept;

  /// No description provided for @trialEndCta.
  ///
  /// In en, this message translates to:
  /// **'Get Pro · {plan} {price}'**
  String trialEndCta(String plan, String price);

  /// No description provided for @setProTrialSub.
  ///
  /// In en, this message translates to:
  /// **'Pro trial · {n} days left, ends {date}'**
  String setProTrialSub(String n, String date);

  /// No description provided for @setProEndedSub.
  ///
  /// In en, this message translates to:
  /// **'Free · trial ended {date}'**
  String setProEndedSub(String date);

  /// No description provided for @proManagePlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get proManagePlan;

  /// No description provided for @proManagePlanFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get proManagePlanFree;

  /// No description provided for @proManageTrial.
  ///
  /// In en, this message translates to:
  /// **'Pro trial'**
  String get proManageTrial;

  /// No description provided for @proManageStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get proManageStarted;

  /// No description provided for @proManageEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get proManageEnds;

  /// No description provided for @proManageEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get proManageEnded;

  /// No description provided for @proManageTried.
  ///
  /// In en, this message translates to:
  /// **'Features tried'**
  String get proManageTried;

  /// No description provided for @proManageTriedValue.
  ///
  /// In en, this message translates to:
  /// **'{n} of 10'**
  String proManageTriedValue(String n);

  /// No description provided for @proManageEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Free · trial ended'**
  String get proManageEndedTitle;

  /// No description provided for @proManageEndedBody.
  ///
  /// In en, this message translates to:
  /// **'Your 14 days of Pro ended on {date}.'**
  String proManageEndedBody(String date);

  /// No description provided for @proManageKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro: see plans'**
  String get proManageKeep;

  /// No description provided for @proManageGet.
  ///
  /// In en, this message translates to:
  /// **'Get Pro: see plans'**
  String get proManageGet;

  /// No description provided for @chartPeriod7d.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get chartPeriod7d;

  /// No description provided for @chartPeriod7dSub.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get chartPeriod7dSub;

  /// No description provided for @floatingHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'Floating header'**
  String get floatingHeaderTitle;

  /// No description provided for @floatingHeaderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The header turns into a pill when you scroll'**
  String get floatingHeaderSubtitle;

  /// No description provided for @floatingHeaderSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get floatingHeaderSwitchOn;

  /// No description provided for @floatingHeaderSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Off · the header scrolls away with the page'**
  String get floatingHeaderSwitchOff;

  /// No description provided for @floatingHeaderSection.
  ///
  /// In en, this message translates to:
  /// **'Show the pill'**
  String get floatingHeaderSection;

  /// No description provided for @floatingHeaderAlways.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get floatingHeaderAlways;

  /// No description provided for @floatingHeaderScrollUp.
  ///
  /// In en, this message translates to:
  /// **'When scrolling up'**
  String get floatingHeaderScrollUp;

  /// No description provided for @floatingHeaderScrollStop.
  ///
  /// In en, this message translates to:
  /// **'When scrolling stops'**
  String get floatingHeaderScrollStop;

  /// No description provided for @floatingHeaderOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get floatingHeaderOff;

  /// No description provided for @floatingHeaderPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'{option}, preview of the header'**
  String floatingHeaderPreviewLabel(String option);

  /// No description provided for @setKwFloatingHeader.
  ///
  /// In en, this message translates to:
  /// **'floating header pill sticky top bar scroll hide app bar title bar'**
  String get setKwFloatingHeader;

  /// No description provided for @aboutChangelogTitle.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get aboutChangelogTitle;

  /// No description provided for @aboutChangelogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What changed in each version'**
  String get aboutChangelogSubtitle;

  /// No description provided for @txnFallbackExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get txnFallbackExpense;

  /// No description provided for @txnFallbackIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get txnFallbackIncome;

  /// No description provided for @addSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Configure add transaction'**
  String get addSetTitle;

  /// No description provided for @addSetRow.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get addSetRow;

  /// No description provided for @addSetRowSub.
  ///
  /// In en, this message translates to:
  /// **'Autofill and quick amounts'**
  String get addSetRowSub;

  /// No description provided for @addSetSecAutofill.
  ///
  /// In en, this message translates to:
  /// **'Autofill'**
  String get addSetSecAutofill;

  /// No description provided for @addSetAutofillRow.
  ///
  /// In en, this message translates to:
  /// **'Autofill from a suggestion'**
  String get addSetAutofillRow;

  /// No description provided for @addSetFills.
  ///
  /// In en, this message translates to:
  /// **'Fills {value}'**
  String addSetFills(String value);

  /// No description provided for @addSetOff.
  ///
  /// In en, this message translates to:
  /// **'Off: only the name is filled'**
  String get addSetOff;

  /// No description provided for @addSetAutofillHint.
  ///
  /// In en, this message translates to:
  /// **'When you pick a past transaction while typing a name.'**
  String get addSetAutofillHint;

  /// No description provided for @addSetSheetSub.
  ///
  /// In en, this message translates to:
  /// **'What Kuber copies when you pick a past transaction'**
  String get addSetSheetSub;

  /// No description provided for @addSetExampleLabel.
  ///
  /// In en, this message translates to:
  /// **'Example: you type \"Gro\" and pick'**
  String get addSetExampleLabel;

  /// No description provided for @addSetExampleName.
  ///
  /// In en, this message translates to:
  /// **'Weekly groceries'**
  String get addSetExampleName;

  /// No description provided for @addSetExampleSub.
  ///
  /// In en, this message translates to:
  /// **'{amount} · Groceries · Cash · 2 tags · a note'**
  String addSetExampleSub(String amount);

  /// No description provided for @addSetFAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get addSetFAmount;

  /// No description provided for @addSetFCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get addSetFCategory;

  /// No description provided for @addSetFAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get addSetFAccount;

  /// No description provided for @addSetFNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get addSetFNote;

  /// No description provided for @addSetFTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get addSetFTags;

  /// No description provided for @addSetVCategory.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get addSetVCategory;

  /// No description provided for @addSetVAccount.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get addSetVAccount;

  /// No description provided for @addSetVNote.
  ///
  /// In en, this message translates to:
  /// **'\"BigBasket, weekly order\"'**
  String get addSetVNote;

  /// No description provided for @addSetVTags.
  ///
  /// In en, this message translates to:
  /// **'#home, #monthly'**
  String get addSetVTags;

  /// No description provided for @addSetLeftEmpty.
  ///
  /// In en, this message translates to:
  /// **'Left empty'**
  String get addSetLeftEmpty;

  /// No description provided for @addSetNever.
  ///
  /// In en, this message translates to:
  /// **'Kuber never replaces something you already typed: the amount and note fill only when empty, tags are added to yours.'**
  String get addSetNever;

  /// No description provided for @addSetDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get addSetDone;

  /// No description provided for @addSetSecQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick amounts'**
  String get addSetSecQuick;

  /// No description provided for @addSetShowQuick.
  ///
  /// In en, this message translates to:
  /// **'Show quick amounts'**
  String get addSetShowQuick;

  /// No description provided for @addSetShowQuickSub.
  ///
  /// In en, this message translates to:
  /// **'Chips under the amount that add or take away'**
  String get addSetShowQuickSub;

  /// No description provided for @addSetAmounts.
  ///
  /// In en, this message translates to:
  /// **'Amounts'**
  String get addSetAmounts;

  /// No description provided for @addSetTapChange.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get addSetTapChange;

  /// No description provided for @addSetReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get addSetReset;

  /// No description provided for @addSetQaSub.
  ///
  /// In en, this message translates to:
  /// **'+ adds to the amount, − takes away'**
  String get addSetQaSub;

  /// No description provided for @addSetChip.
  ///
  /// In en, this message translates to:
  /// **'Chip {n}'**
  String addSetChip(String n);

  /// No description provided for @addSetQaNote.
  ///
  /// In en, this message translates to:
  /// **'Whole rupees, more than 0, each chip different. They show in this order.'**
  String get addSetQaNote;

  /// No description provided for @addSetErrEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get addSetErrEmpty;

  /// No description provided for @addSetErrZero.
  ///
  /// In en, this message translates to:
  /// **'Must be more than {zero}'**
  String addSetErrZero(String zero);

  /// No description provided for @addSetErrDup.
  ///
  /// In en, this message translates to:
  /// **'Already used by chip {n}'**
  String addSetErrDup(String n);

  /// No description provided for @addSetSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get addSetSave;

  /// No description provided for @addSetSaved.
  ///
  /// In en, this message translates to:
  /// **'Quick amounts saved'**
  String get addSetSaved;

  /// No description provided for @addSetKw.
  ///
  /// In en, this message translates to:
  /// **'add transaction autofill suggestion fill quick amounts chips plus minus name form defaults configure'**
  String get addSetKw;

  /// No description provided for @addFormNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get addFormNameOptional;

  /// No description provided for @addFormConfigure.
  ///
  /// In en, this message translates to:
  /// **'Configure add transaction'**
  String get addFormConfigure;

  /// No description provided for @addFormSetBy.
  ///
  /// In en, this message translates to:
  /// **'Set by {source}'**
  String addFormSetBy(String source);

  /// No description provided for @addFormYouCanChange.
  ///
  /// In en, this message translates to:
  /// **'You can change'**
  String get addFormYouCanChange;

  /// No description provided for @linkedPartOf.
  ///
  /// In en, this message translates to:
  /// **'Part of {name}'**
  String linkedPartOf(String name);

  /// No description provided for @linkedPartOfLedger.
  ///
  /// In en, this message translates to:
  /// **'Part of a ledger entry'**
  String get linkedPartOfLedger;

  /// No description provided for @linkedShowIn.
  ///
  /// In en, this message translates to:
  /// **'Show in {name}'**
  String linkedShowIn(String name);

  /// No description provided for @linkedShowLedger.
  ///
  /// In en, this message translates to:
  /// **'Show ledger entry'**
  String get linkedShowLedger;

  /// No description provided for @linkedUpdatedFrom.
  ///
  /// In en, this message translates to:
  /// **'Updated from {source}'**
  String linkedUpdatedFrom(String source);

  /// No description provided for @linkedSetBy.
  ///
  /// In en, this message translates to:
  /// **'Set by {source}'**
  String linkedSetBy(String source);

  /// No description provided for @linkedYouCanChange.
  ///
  /// In en, this message translates to:
  /// **'You can change'**
  String get linkedYouCanChange;

  /// No description provided for @linkedTheLedger.
  ///
  /// In en, this message translates to:
  /// **'the ledger'**
  String get linkedTheLedger;

  /// No description provided for @linkedWhyChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change this in {source}'**
  String linkedWhyChangeTitle(String source);

  /// No description provided for @linkedWhyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this in {source}'**
  String linkedWhyDeleteTitle(String source);

  /// No description provided for @linkedWhyLoan.
  ///
  /// In en, this message translates to:
  /// **'This payment belongs to {name}. Change it there so the loan stays correct.'**
  String linkedWhyLoan(String name);

  /// No description provided for @linkedWhyLoanDelete.
  ///
  /// In en, this message translates to:
  /// **'This payment belongs to {name}. Delete or change it there so the loan stays correct.'**
  String linkedWhyLoanDelete(String name);

  /// No description provided for @linkedWhyLent.
  ///
  /// In en, this message translates to:
  /// **'This money lent belongs to the ledger entry with {name}. Change it there so what {name} owes stays correct.'**
  String linkedWhyLent(String name);

  /// No description provided for @linkedWhyLentDelete.
  ///
  /// In en, this message translates to:
  /// **'This money lent belongs to the ledger entry with {name}. Delete or change it there so what {name} owes stays correct.'**
  String linkedWhyLentDelete(String name);

  /// No description provided for @linkedWhyBorrowed.
  ///
  /// In en, this message translates to:
  /// **'This money borrowed belongs to the ledger entry with {name}. Change it there so what you owe stays correct.'**
  String linkedWhyBorrowed(String name);

  /// No description provided for @linkedWhyBorrowedDelete.
  ///
  /// In en, this message translates to:
  /// **'This money borrowed belongs to the ledger entry with {name}. Delete or change it there so what you owe stays correct.'**
  String linkedWhyBorrowedDelete(String name);

  /// No description provided for @linkedWhyInvestment.
  ///
  /// In en, this message translates to:
  /// **'This contribution belongs to {name}. Change it there so the investment stays correct.'**
  String linkedWhyInvestment(String name);

  /// No description provided for @linkedWhyInvestmentDelete.
  ///
  /// In en, this message translates to:
  /// **'This contribution belongs to {name}. Delete or change it there so the investment stays correct.'**
  String linkedWhyInvestmentDelete(String name);

  /// No description provided for @linkedFieldLine.
  ///
  /// In en, this message translates to:
  /// **'You tried to change: {field}. Note, tags and attachments can be changed here.'**
  String linkedFieldLine(String field);

  /// No description provided for @linkedRemovedLoan.
  ///
  /// In en, this message translates to:
  /// **'This payment was removed from {name}'**
  String linkedRemovedLoan(String name);

  /// No description provided for @linkedRemovedLedger.
  ///
  /// In en, this message translates to:
  /// **'This entry was removed from the ledger'**
  String get linkedRemovedLedger;

  /// No description provided for @linkedRemovedInvestment.
  ///
  /// In en, this message translates to:
  /// **'This contribution was removed from {name}'**
  String linkedRemovedInvestment(String name);

  /// No description provided for @linkedSwipe.
  ///
  /// In en, this message translates to:
  /// **'Linked to {source}. Change it there.'**
  String linkedSwipe(String source);

  /// No description provided for @linkedShowAction.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get linkedShowAction;

  /// No description provided for @linkedBulkSkipped.
  ///
  /// In en, this message translates to:
  /// **'{m} linked transactions are skipped. Change those from their loan or ledger entry.'**
  String linkedBulkSkipped(String m);

  /// No description provided for @linkedBulkDone.
  ///
  /// In en, this message translates to:
  /// **'{n} deleted. {m} linked transactions skipped.'**
  String linkedBulkDone(String n, String m);

  /// No description provided for @linkedDeleteN.
  ///
  /// In en, this message translates to:
  /// **'Delete {n}'**
  String linkedDeleteN(String n);

  /// No description provided for @linkedNothingTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to delete'**
  String get linkedNothingTitle;

  /// No description provided for @linkedNothingBody.
  ///
  /// In en, this message translates to:
  /// **'All {m} selected transactions belong to a loan or the ledger. Change them there.'**
  String linkedNothingBody(String m);

  /// No description provided for @linkedWasLoan.
  ///
  /// In en, this message translates to:
  /// **'Was part of a deleted loan'**
  String get linkedWasLoan;

  /// No description provided for @linkedWasInvestment.
  ///
  /// In en, this message translates to:
  /// **'Was part of a deleted investment'**
  String get linkedWasInvestment;

  /// No description provided for @linkedWasLedger.
  ///
  /// In en, this message translates to:
  /// **'Was part of a deleted ledger entry'**
  String get linkedWasLedger;

  /// No description provided for @linkedLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get linkedLocked;

  /// No description provided for @linkedRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get linkedRowLabel;

  /// No description provided for @wdgAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get wdgAdd;

  /// No description provided for @wdgViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get wdgViewAll;

  /// No description provided for @wdgTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get wdgTryAgain;

  /// No description provided for @wdgCantLoadLong.
  ///
  /// In en, this message translates to:
  /// **'Can\'t load right now'**
  String get wdgCantLoadLong;

  /// No description provided for @wdgCantLoad.
  ///
  /// In en, this message translates to:
  /// **'Can\'t load'**
  String get wdgCantLoad;

  /// No description provided for @wdgIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get wdgIncome;

  /// No description provided for @wdgExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get wdgExpense;

  /// No description provided for @wdgToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get wdgToday;

  /// No description provided for @wdgYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get wdgYesterday;

  /// No description provided for @wdgNetTitle.
  ///
  /// In en, this message translates to:
  /// **'{month} net'**
  String wdgNetTitle(String month);

  /// No description provided for @wdgNetWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get wdgNetWeek;

  /// No description provided for @wdgNetEmpty.
  ///
  /// In en, this message translates to:
  /// **'No transactions this month yet'**
  String get wdgNetEmpty;

  /// No description provided for @wdgAcctTitle.
  ///
  /// In en, this message translates to:
  /// **'Account balance'**
  String get wdgAcctTitle;

  /// No description provided for @wdgAcctRemoved.
  ///
  /// In en, this message translates to:
  /// **'This account was removed'**
  String get wdgAcctRemoved;

  /// No description provided for @wdgPickOne.
  ///
  /// In en, this message translates to:
  /// **'Pick one'**
  String get wdgPickOne;

  /// No description provided for @wdgCreditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get wdgCreditCard;

  /// No description provided for @wdgOwedLimit.
  ///
  /// In en, this message translates to:
  /// **'Owed · limit {amount}'**
  String wdgOwedLimit(String amount);

  /// No description provided for @wdgSmsToReview.
  ///
  /// In en, this message translates to:
  /// **'{n} to review'**
  String wdgSmsToReview(String n);

  /// No description provided for @wdgSmsBank.
  ///
  /// In en, this message translates to:
  /// **'Bank SMS'**
  String get wdgSmsBank;

  /// No description provided for @wdgSmsCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get wdgSmsCaughtUp;

  /// No description provided for @wdgSmsNone.
  ///
  /// In en, this message translates to:
  /// **'No new bank SMS'**
  String get wdgSmsNone;

  /// No description provided for @wdgEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'Next 30 days'**
  String get wdgEventsTitle;

  /// No description provided for @wdgEventsShort.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get wdgEventsShort;

  /// No description provided for @wdgMore.
  ///
  /// In en, this message translates to:
  /// **'+{n} more'**
  String wdgMore(String n);

  /// No description provided for @wdgEventsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing due in the next 30 days'**
  String get wdgEventsEmpty;

  /// No description provided for @wdgAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get wdgAddReminder;

  /// No description provided for @wdgRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get wdgRecentTitle;

  /// No description provided for @wdgRecentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your transactions will show here'**
  String get wdgRecentEmpty;

  /// No description provided for @wdgAddTxn.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get wdgAddTxn;

  /// No description provided for @wdgTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Spending trend'**
  String get wdgTrendTitle;

  /// No description provided for @wdgTrendShort.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get wdgTrendShort;

  /// No description provided for @wdgLast7.
  ///
  /// In en, this message translates to:
  /// **'last 7 days'**
  String get wdgLast7;

  /// No description provided for @wdgLast4w.
  ///
  /// In en, this message translates to:
  /// **'last 4 weeks'**
  String get wdgLast4w;

  /// No description provided for @wdgLast6m.
  ///
  /// In en, this message translates to:
  /// **'last 6 months'**
  String get wdgLast6m;

  /// No description provided for @wdgTrendEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a few transactions to see a trend'**
  String get wdgTrendEmpty;

  /// No description provided for @wdgDonutTitle.
  ///
  /// In en, this message translates to:
  /// **'{month} by category'**
  String wdgDonutTitle(String month);

  /// No description provided for @wdgDonutEmpty.
  ///
  /// In en, this message translates to:
  /// **'No spending this month yet'**
  String get wdgDonutEmpty;

  /// No description provided for @wdgOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get wdgOther;

  /// No description provided for @wdgBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budgets · {month}'**
  String wdgBudgetTitle(String month);

  /// No description provided for @wdgBudgetEmpty.
  ///
  /// In en, this message translates to:
  /// **'Set a budget to track it here'**
  String get wdgBudgetEmpty;

  /// No description provided for @wdgAddBudget.
  ///
  /// In en, this message translates to:
  /// **'Add budget'**
  String get wdgAddBudget;

  /// No description provided for @wdgNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get wdgNotesTitle;

  /// No description provided for @wdgAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get wdgAddNote;

  /// No description provided for @wdgViewAllNotes.
  ///
  /// In en, this message translates to:
  /// **'View all notes'**
  String get wdgViewAllNotes;

  /// No description provided for @wdgNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Jot down a list or a split. Kuber can turn lines into transactions.'**
  String get wdgNotesEmpty;

  /// No description provided for @wdgUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled note'**
  String get wdgUntitled;

  /// No description provided for @wdgQaAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get wdgQaAdd;

  /// No description provided for @wdgQaVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get wdgQaVoice;

  /// No description provided for @wdgQaRecurring.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get wdgQaRecurring;

  /// No description provided for @wdgQaLoan.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get wdgQaLoan;

  /// No description provided for @wdgQaInvest.
  ///
  /// In en, this message translates to:
  /// **'Invest'**
  String get wdgQaInvest;

  /// No description provided for @wdgQaLend.
  ///
  /// In en, this message translates to:
  /// **'Lend'**
  String get wdgQaLend;

  /// No description provided for @wdgQaAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get wdgQaAsk;

  /// No description provided for @wdgQaCalc.
  ///
  /// In en, this message translates to:
  /// **'Calc'**
  String get wdgQaCalc;

  /// No description provided for @wdgQaNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get wdgQaNotes;

  /// No description provided for @wdgQaSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get wdgQaSms;

  /// No description provided for @wdgSetAdd.
  ///
  /// In en, this message translates to:
  /// **'Add widget'**
  String get wdgSetAdd;

  /// No description provided for @wdgSetSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get wdgSetSave;

  /// No description provided for @wdgSetColours.
  ///
  /// In en, this message translates to:
  /// **'Colours'**
  String get wdgSetColours;

  /// No description provided for @wdgModeApp.
  ///
  /// In en, this message translates to:
  /// **'App accent'**
  String get wdgModeApp;

  /// No description provided for @wdgModeWall.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper colours'**
  String get wdgModeWall;

  /// No description provided for @wdgModeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get wdgModeLight;

  /// No description provided for @wdgModeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get wdgModeDark;

  /// No description provided for @wdgSetBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get wdgSetBackground;

  /// No description provided for @wdgSetHide.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get wdgSetHide;

  /// No description provided for @wdgSetHideSub.
  ///
  /// In en, this message translates to:
  /// **'Shows {mask} instead'**
  String wdgSetHideSub(String mask);

  /// No description provided for @wdgSetPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get wdgSetPeriod;

  /// No description provided for @wdgPeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get wdgPeriodMonth;

  /// No description provided for @wdgPeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get wdgPeriodWeek;

  /// No description provided for @wdgSetAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get wdgSetAccount;

  /// No description provided for @wdgSetNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get wdgSetNoAccounts;

  /// No description provided for @wdgSetButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get wdgSetButtons;

  /// No description provided for @wdgSetButtonsCount.
  ///
  /// In en, this message translates to:
  /// **'{n} of 8'**
  String wdgSetButtonsCount(String n);

  /// No description provided for @wdgSetStartOn.
  ///
  /// In en, this message translates to:
  /// **'Start on'**
  String get wdgSetStartOn;

  /// No description provided for @wdgSetButtonsHint.
  ///
  /// In en, this message translates to:
  /// **'The 4×1 size shows the first four; larger sizes show up to eight.'**
  String get wdgSetButtonsHint;

  /// No description provided for @wdgBtnAdd.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get wdgBtnAdd;

  /// No description provided for @wdgBtnVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice add'**
  String get wdgBtnVoice;

  /// No description provided for @wdgBtnRecurring.
  ///
  /// In en, this message translates to:
  /// **'Add recurring'**
  String get wdgBtnRecurring;

  /// No description provided for @wdgBtnLoan.
  ///
  /// In en, this message translates to:
  /// **'Add loan'**
  String get wdgBtnLoan;

  /// No description provided for @wdgBtnInvest.
  ///
  /// In en, this message translates to:
  /// **'Add investment'**
  String get wdgBtnInvest;

  /// No description provided for @wdgBtnLend.
  ///
  /// In en, this message translates to:
  /// **'Lend / borrow'**
  String get wdgBtnLend;

  /// No description provided for @wdgBtnAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get wdgBtnAsk;

  /// No description provided for @wdgBtnCalc.
  ///
  /// In en, this message translates to:
  /// **'Calculators'**
  String get wdgBtnCalc;

  /// No description provided for @wdgBtnNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get wdgBtnNotes;

  /// No description provided for @wdgBtnSms.
  ///
  /// In en, this message translates to:
  /// **'SMS import'**
  String get wdgBtnSms;

  /// No description provided for @wdgNameNet.
  ///
  /// In en, this message translates to:
  /// **'Monthly net'**
  String get wdgNameNet;

  /// No description provided for @wdgNameAccount.
  ///
  /// In en, this message translates to:
  /// **'Account balance'**
  String get wdgNameAccount;

  /// No description provided for @wdgNameSms.
  ///
  /// In en, this message translates to:
  /// **'SMS import badge'**
  String get wdgNameSms;

  /// No description provided for @wdgNameEvents.
  ///
  /// In en, this message translates to:
  /// **'Upcoming events'**
  String get wdgNameEvents;

  /// No description provided for @wdgNameRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent transactions'**
  String get wdgNameRecent;

  /// No description provided for @wdgNameQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get wdgNameQuick;

  /// No description provided for @wdgNameTrends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get wdgNameTrends;

  /// No description provided for @wdgNameDonut.
  ///
  /// In en, this message translates to:
  /// **'Category donut'**
  String get wdgNameDonut;

  /// No description provided for @wdgNameBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget status'**
  String get wdgNameBudget;

  /// No description provided for @wdgNameNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get wdgNameNotes;

  /// No description provided for @csvImpCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Moving from another app?'**
  String get csvImpCardTitle;

  /// No description provided for @csvImpCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Now with account_type, so card and wallet accounts come in right'**
  String get csvImpCardDesc;

  /// No description provided for @csvImpSeeColumns.
  ///
  /// In en, this message translates to:
  /// **'See the columns'**
  String get csvImpSeeColumns;

  /// No description provided for @csvImpColsTitle.
  ///
  /// In en, this message translates to:
  /// **'Template columns'**
  String get csvImpColsTitle;

  /// No description provided for @csvImpRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get csvImpRequired;

  /// No description provided for @csvImpOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get csvImpOptional;

  /// No description provided for @csvImpOptionalNew.
  ///
  /// In en, this message translates to:
  /// **'Optional · new'**
  String get csvImpOptionalNew;

  /// No description provided for @csvImpTransfersTag.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get csvImpTransfersTag;

  /// No description provided for @csvImpColsNote.
  ///
  /// In en, this message translates to:
  /// **'account_type sets the type of a new account. Leave it empty and Kuber guesses from the name (for example \"Card\" means credit card); guesses are marked in the preview.'**
  String get csvImpColsNote;

  /// No description provided for @csvImpExDate.
  ///
  /// In en, this message translates to:
  /// **'2026-11-28 or 28/11/2026'**
  String get csvImpExDate;

  /// No description provided for @csvImpExType.
  ///
  /// In en, this message translates to:
  /// **'expense, income or transfer'**
  String get csvImpExType;

  /// No description provided for @csvImpExTags.
  ///
  /// In en, this message translates to:
  /// **'Tags split by |'**
  String get csvImpExTags;

  /// No description provided for @csvImpExIds.
  ///
  /// In en, this message translates to:
  /// **'Used by Kuber exports'**
  String get csvImpExIds;

  /// No description provided for @csvImpPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from CSV'**
  String get csvImpPageTitle;

  /// No description provided for @csvImpPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import preview'**
  String get csvImpPreviewTitle;

  /// No description provided for @csvImpNothingSaved.
  ///
  /// In en, this message translates to:
  /// **'{size} · nothing saved yet'**
  String csvImpNothingSaved(String size);

  /// No description provided for @csvImpGuessOne.
  ///
  /// In en, this message translates to:
  /// **'1 account type was guessed from the name. Check it before you import.'**
  String get csvImpGuessOne;

  /// No description provided for @csvImpGuessMany.
  ///
  /// In en, this message translates to:
  /// **'{n} account types were guessed from the name. Check them before you import.'**
  String csvImpGuessMany(String n);

  /// No description provided for @csvImpSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get csvImpSummary;

  /// No description provided for @csvImpRowsFound.
  ///
  /// In en, this message translates to:
  /// **'Rows found'**
  String get csvImpRowsFound;

  /// No description provided for @csvImpDateRange.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get csvImpDateRange;

  /// No description provided for @csvImpNExpenses.
  ///
  /// In en, this message translates to:
  /// **'{n} expenses'**
  String csvImpNExpenses(String n);

  /// No description provided for @csvImpNIncome.
  ///
  /// In en, this message translates to:
  /// **'{n} income'**
  String csvImpNIncome(String n);

  /// No description provided for @csvImpNTransfers.
  ///
  /// In en, this message translates to:
  /// **'{n} transfers'**
  String csvImpNTransfers(String n);

  /// No description provided for @csvImpDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicates'**
  String get csvImpDuplicates;

  /// No description provided for @csvImpCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get csvImpCategories;

  /// No description provided for @csvImpTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get csvImpTags;

  /// No description provided for @csvImpNExisting.
  ///
  /// In en, this message translates to:
  /// **'{n} existing'**
  String csvImpNExisting(String n);

  /// No description provided for @csvImpNNew.
  ///
  /// In en, this message translates to:
  /// **'{n} new'**
  String csvImpNNew(String n);

  /// No description provided for @csvImpNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get csvImpNone;

  /// No description provided for @csvImpSkipDup.
  ///
  /// In en, this message translates to:
  /// **'Skip possible duplicates'**
  String get csvImpSkipDup;

  /// No description provided for @csvImpSkipDupSub.
  ///
  /// In en, this message translates to:
  /// **'Same date, amount and account as a saved one'**
  String get csvImpSkipDupSub;

  /// No description provided for @csvImpAccountsHeader.
  ///
  /// In en, this message translates to:
  /// **'Accounts in the file · {n}'**
  String csvImpAccountsHeader(String n);

  /// No description provided for @csvImpAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap one to change its type or use an account you already have.'**
  String get csvImpAccountsHint;

  /// No description provided for @csvImpNewAccount.
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get csvImpNewAccount;

  /// No description provided for @csvImpMatches.
  ///
  /// In en, this message translates to:
  /// **'Matches {account}'**
  String csvImpMatches(String account);

  /// No description provided for @csvImpAccountSub.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row · {state}} other{{rows} rows · {state}}}'**
  String csvImpAccountSub(String rows, String state, int count);

  /// No description provided for @csvImpGuessedPill.
  ///
  /// In en, this message translates to:
  /// **'Guessed, check it'**
  String get csvImpGuessedPill;

  /// No description provided for @csvImpExistingPill.
  ///
  /// In en, this message translates to:
  /// **'Existing'**
  String get csvImpExistingPill;

  /// No description provided for @csvImpNewCategories.
  ///
  /// In en, this message translates to:
  /// **'New categories · {n}'**
  String csvImpNewCategories(String n);

  /// No description provided for @csvImpImportN.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Import 1 row} other{Import {n} rows}}'**
  String csvImpImportN(String n, int count);

  /// No description provided for @csvImpFromFile.
  ///
  /// In en, this message translates to:
  /// **'From the file'**
  String get csvImpFromFile;

  /// No description provided for @csvImpType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get csvImpType;

  /// No description provided for @csvImpAddAs.
  ///
  /// In en, this message translates to:
  /// **'Add as'**
  String get csvImpAddAs;

  /// No description provided for @csvImpANew.
  ///
  /// In en, this message translates to:
  /// **'A new account'**
  String get csvImpANew;

  /// No description provided for @csvImpKuberCreates.
  ///
  /// In en, this message translates to:
  /// **'Kuber creates \"{name}\"'**
  String csvImpKuberCreates(String name);

  /// No description provided for @csvImpAnExisting.
  ///
  /// In en, this message translates to:
  /// **'An account I already have'**
  String get csvImpAnExisting;

  /// No description provided for @csvImpPickBelow.
  ///
  /// In en, this message translates to:
  /// **'Pick one below'**
  String get csvImpPickBelow;

  /// No description provided for @csvImpRowsGoBelow.
  ///
  /// In en, this message translates to:
  /// **'Rows go into the account below'**
  String get csvImpRowsGoBelow;

  /// No description provided for @csvImpYourAccounts.
  ///
  /// In en, this message translates to:
  /// **'Your accounts'**
  String get csvImpYourAccounts;

  /// No description provided for @csvImpGuessNote.
  ///
  /// In en, this message translates to:
  /// **'Guessed from \"{word}\" in the name. The file has no account_type column.'**
  String csvImpGuessNote(String word);

  /// No description provided for @csvImpGuessNoteBad.
  ///
  /// In en, this message translates to:
  /// **'Guessed from \"{word}\" in the name. The account_type value was not recognised.'**
  String csvImpGuessNoteBad(String word);

  /// No description provided for @csvImpGuessNoteBank.
  ///
  /// In en, this message translates to:
  /// **'Nothing in the name says more, so Kuber guessed a bank account.'**
  String get csvImpGuessNoteBank;

  /// No description provided for @csvImpNRows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row} other{{n} rows}}'**
  String csvImpNRows(String n, int count);

  /// No description provided for @csvImpImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing'**
  String get csvImpImporting;

  /// No description provided for @csvImpNOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total}'**
  String csvImpNOfTotal(String n, String total);

  /// No description provided for @csvImpSecondsLeft.
  ///
  /// In en, this message translates to:
  /// **'About {s} seconds left'**
  String csvImpSecondsLeft(String s);

  /// No description provided for @csvImpFewSeconds.
  ///
  /// In en, this message translates to:
  /// **'A few seconds left'**
  String get csvImpFewSeconds;

  /// No description provided for @csvImpImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get csvImpImported;

  /// No description provided for @csvImpSkippedDup.
  ///
  /// In en, this message translates to:
  /// **'Skipped as duplicates'**
  String get csvImpSkippedDup;

  /// No description provided for @csvImpFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get csvImpFailed;

  /// No description provided for @csvImpFailedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Failed so far'**
  String get csvImpFailedSoFar;

  /// No description provided for @csvImpKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep Kuber open until this finishes. If you leave, the import pauses and continues when you come back.'**
  String get csvImpKeepOpen;

  /// No description provided for @csvImpStop.
  ///
  /// In en, this message translates to:
  /// **'Stop import'**
  String get csvImpStop;

  /// No description provided for @csvImpStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the import?'**
  String get csvImpStopTitle;

  /// No description provided for @csvImpStopBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row is already imported and stays. The other {m} are not imported.} other{{n} rows are already imported and stay. The other {m} are not imported.}}'**
  String csvImpStopBody(String n, String m, int count);

  /// No description provided for @csvImpStopBodyAtomic.
  ///
  /// In en, this message translates to:
  /// **'Stopping cancels the whole import. Nothing is erased and nothing is imported.'**
  String get csvImpStopBodyAtomic;

  /// No description provided for @csvImpKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get csvImpKeepGoing;

  /// No description provided for @csvImpStopBtn.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get csvImpStopBtn;

  /// No description provided for @csvImpResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Import result'**
  String get csvImpResultTitle;

  /// No description provided for @csvImpFinished.
  ///
  /// In en, this message translates to:
  /// **'Import finished'**
  String get csvImpFinished;

  /// No description provided for @csvImpAllImported.
  ///
  /// In en, this message translates to:
  /// **'Every row was imported.'**
  String get csvImpAllImported;

  /// No description provided for @csvImpSomeFailed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row could not be imported. Download it, fix it and import only that row.} other{{n} rows could not be imported. Download them, fix them and import only those.}}'**
  String csvImpSomeFailed(String n, int count);

  /// No description provided for @csvImpOneFailed.
  ///
  /// In en, this message translates to:
  /// **'1 row could not be imported. Download it, fix it and import only that one.'**
  String get csvImpOneFailed;

  /// No description provided for @csvImpNothingImported.
  ///
  /// In en, this message translates to:
  /// **'Nothing was imported'**
  String get csvImpNothingImported;

  /// No description provided for @csvImpAllFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Every row had a problem. Fix them in the file and try again.'**
  String get csvImpAllFailedBody;

  /// No description provided for @csvImpStopped.
  ///
  /// In en, this message translates to:
  /// **'Import stopped'**
  String get csvImpStopped;

  /// No description provided for @csvImpStoppedBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row was imported before you stopped. {m} were not imported.} other{{n} rows were imported before you stopped. {m} were not imported.}}'**
  String csvImpStoppedBody(String n, String m, int count);

  /// No description provided for @csvImpWhyFailed.
  ///
  /// In en, this message translates to:
  /// **'Why rows failed'**
  String get csvImpWhyFailed;

  /// No description provided for @csvImpGDate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: date not recognised} other{{n} rows: date not recognised}}'**
  String csvImpGDate(String n, int count);

  /// No description provided for @csvImpGAmount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: amount missing or not a number} other{{n} rows: amount missing or not a number}}'**
  String csvImpGAmount(String n, int count);

  /// No description provided for @csvImpGType.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: type is not expense, income or transfer} other{{n} rows: type is not expense, income or transfer}}'**
  String csvImpGType(String n, int count);

  /// No description provided for @csvImpGTransfer.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: transfer is missing an account} other{{n} rows: transfer is missing an account}}'**
  String csvImpGTransfer(String n, int count);

  /// No description provided for @csvImpGAccountType.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: account type not recognised} other{{n} rows: account type not recognised}}'**
  String csvImpGAccountType(String n, int count);

  /// No description provided for @csvImpGLayout.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row: file uses a different column layout} other{{n} rows: file uses a different column layout}}'**
  String csvImpGLayout(String n, int count);

  /// No description provided for @csvImpHDate.
  ///
  /// In en, this message translates to:
  /// **'Use a date like 2026-11-28 or 28/11/2026'**
  String get csvImpHDate;

  /// No description provided for @csvImpHAmount.
  ///
  /// In en, this message translates to:
  /// **'Use digits only, like 1240.50'**
  String get csvImpHAmount;

  /// No description provided for @csvImpHType.
  ///
  /// In en, this message translates to:
  /// **'Use one of: expense, income, transfer'**
  String get csvImpHType;

  /// No description provided for @csvImpHTransfer.
  ///
  /// In en, this message translates to:
  /// **'Fill in from_account and to_account'**
  String get csvImpHTransfer;

  /// No description provided for @csvImpHAccountType.
  ///
  /// In en, this message translates to:
  /// **'Use bank, cash, wallet, credit_card or overdraft'**
  String get csvImpHAccountType;

  /// No description provided for @csvImpHLayout.
  ///
  /// In en, this message translates to:
  /// **'Columns found: {cols}'**
  String csvImpHLayout(String cols);

  /// No description provided for @csvImpDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed rows'**
  String get csvImpDownloadFailed;

  /// No description provided for @csvImpDownloadFailedSub.
  ///
  /// In en, this message translates to:
  /// **'Saves a CSV with the original columns and a failure_reason column. Fix them and import that file; only those rows come in.'**
  String get csvImpDownloadFailedSub;

  /// No description provided for @csvImpSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved kuber_failed_rows.csv'**
  String get csvImpSaved;

  /// No description provided for @csvImpGoHistory.
  ///
  /// In en, this message translates to:
  /// **'Go to History'**
  String get csvImpGoHistory;

  /// No description provided for @csvImpChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another file'**
  String get csvImpChooseAnother;

  /// No description provided for @csvImpFailedOverline.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get csvImpFailedOverline;

  /// No description provided for @csvImpGuessedOverline.
  ///
  /// In en, this message translates to:
  /// **'Imported, type guessed'**
  String get csvImpGuessedOverline;

  /// No description provided for @csvImpRowN.
  ///
  /// In en, this message translates to:
  /// **'Row {n}'**
  String csvImpRowN(String n);

  /// No description provided for @csvImpAndMore.
  ///
  /// In en, this message translates to:
  /// **'and {n} more'**
  String csvImpAndMore(String n);

  /// No description provided for @csvImpNotCsv.
  ///
  /// In en, this message translates to:
  /// **'This is not a CSV file'**
  String get csvImpNotCsv;

  /// No description provided for @csvImpNotCsvBody.
  ///
  /// In en, this message translates to:
  /// **'\"{file}\" is not a CSV file. Export your data as CSV (comma separated) and pick that file.'**
  String csvImpNotCsvBody(String file);

  /// No description provided for @csvImpEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'This file has no rows'**
  String get csvImpEmptyTitle;

  /// No description provided for @csvImpEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'\"{file}\" has the column names but no transactions under them.'**
  String csvImpEmptyBody(String file);

  /// No description provided for @csvImpMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'A required column is missing'**
  String get csvImpMissingTitle;

  /// No description provided for @csvImpMissingBody.
  ///
  /// In en, this message translates to:
  /// **'\"{file}\" has no {column} column. Kuber needs date, amount and type; the rest are optional.'**
  String csvImpMissingBody(String file, String column);

  /// No description provided for @csvImpFound.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get csvImpFound;

  /// No description provided for @csvImpMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get csvImpMissing;

  /// No description provided for @scVoiceAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice add'**
  String get scVoiceAddTitle;

  /// No description provided for @scVoiceAddSub.
  ///
  /// In en, this message translates to:
  /// **'Say it, Kuber fills in the rest'**
  String get scVoiceAddSub;

  /// No description provided for @scNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get scNew;

  /// No description provided for @scAlwaysHere.
  ///
  /// In en, this message translates to:
  /// **'Always here'**
  String get scAlwaysHere;

  /// No description provided for @scAlwaysHereSub.
  ///
  /// In en, this message translates to:
  /// **'Always here, can\'t be removed'**
  String get scAlwaysHereSub;

  /// No description provided for @scYourActions.
  ///
  /// In en, this message translates to:
  /// **'Your actions · {n} of 8'**
  String scYourActions(String n);

  /// No description provided for @scAddMenuHint.
  ///
  /// In en, this message translates to:
  /// **'Long press + to open this menu. Drag to reorder.'**
  String get scAddMenuHint;

  /// No description provided for @csvImpRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String csvImpRange(String from, String to);

  /// No description provided for @wdgNameAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber bar'**
  String get wdgNameAsk;

  /// No description provided for @wdgNameVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice add'**
  String get wdgNameVoice;

  /// No description provided for @wdgNameQadd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get wdgNameQadd;

  /// No description provided for @wdgNameToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s spending'**
  String get wdgNameToday;

  /// No description provided for @wdgNameLedger.
  ///
  /// In en, this message translates to:
  /// **'Lent and borrowed'**
  String get wdgNameLedger;

  /// No description provided for @wdgNameCal.
  ///
  /// In en, this message translates to:
  /// **'Spending calendar'**
  String get wdgNameCal;

  /// No description provided for @wdgAskHint.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber about your money'**
  String get wdgAskHint;

  /// No description provided for @wdgTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Spent today'**
  String get wdgTodayTitle;

  /// No description provided for @wdgTodayNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet today'**
  String get wdgTodayNothing;

  /// No description provided for @wdgTodayWeek.
  ///
  /// In en, this message translates to:
  /// **'Week {amount}'**
  String wdgTodayWeek(String amount);

  /// No description provided for @wdgTodayLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left this week'**
  String wdgTodayLeft(String amount);

  /// No description provided for @wdgLedgerGet.
  ///
  /// In en, this message translates to:
  /// **'You get back'**
  String get wdgLedgerGet;

  /// No description provided for @wdgLedgerOwe.
  ///
  /// In en, this message translates to:
  /// **'You owe'**
  String get wdgLedgerOwe;

  /// No description provided for @wdgLedgerNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String wdgLedgerNext(String name);

  /// No description provided for @wdgLedgerEmpty.
  ///
  /// In en, this message translates to:
  /// **'Track money you lend or borrow'**
  String get wdgLedgerEmpty;

  /// No description provided for @wdgCalLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get wdgCalLess;

  /// No description provided for @wdgCalMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get wdgCalMore;

  /// No description provided for @wdgCalEmpty.
  ///
  /// In en, this message translates to:
  /// **'Days fill in as you spend'**
  String get wdgCalEmpty;

  /// No description provided for @wdgDescAsk.
  ///
  /// In en, this message translates to:
  /// **'Looks like a search bar; opens Ask Kuber with the keyboard up'**
  String get wdgDescAsk;

  /// No description provided for @wdgDescVoice.
  ///
  /// In en, this message translates to:
  /// **'Starts voice add straight away'**
  String get wdgDescVoice;

  /// No description provided for @wdgDescQadd.
  ///
  /// In en, this message translates to:
  /// **'Opens Add transaction'**
  String get wdgDescQadd;

  /// No description provided for @wdgDescToday.
  ///
  /// In en, this message translates to:
  /// **'Spent today and this week, plus budget left'**
  String get wdgDescToday;

  /// No description provided for @wdgDescLedger.
  ///
  /// In en, this message translates to:
  /// **'What you get back, what you owe, and the next due'**
  String get wdgDescLedger;

  /// No description provided for @wdgDescCal.
  ///
  /// In en, this message translates to:
  /// **'This month as a grid of days, coloured by spending'**
  String get wdgDescCal;

  /// No description provided for @wdgGalTitle.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets'**
  String get wdgGalTitle;

  /// No description provided for @wdgGalSub.
  ///
  /// In en, this message translates to:
  /// **'{n} widgets, all free. Long press a widget on your home screen to resize it or change its settings.'**
  String wdgGalSub(String n);

  /// No description provided for @wdgGalAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wdgGalAll;

  /// No description provided for @wdgGalGlance.
  ///
  /// In en, this message translates to:
  /// **'At a glance'**
  String get wdgGalGlance;

  /// No description provided for @wdgGalLists.
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get wdgGalLists;

  /// No description provided for @wdgGalCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get wdgGalCharts;

  /// No description provided for @wdgGalShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get wdgGalShortcuts;

  /// No description provided for @wdgGalNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get wdgGalNew;

  /// No description provided for @wdgGalSizes.
  ///
  /// In en, this message translates to:
  /// **'Sizes'**
  String get wdgGalSizes;

  /// No description provided for @wdgGalAddHome.
  ///
  /// In en, this message translates to:
  /// **'Add to home screen'**
  String get wdgGalAddHome;

  /// No description provided for @wdgGalNote.
  ///
  /// In en, this message translates to:
  /// **'Settings on placement: colours, background and hide amounts.'**
  String get wdgGalNote;

  /// No description provided for @wdgGalFallbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Add from your home screen'**
  String get wdgGalFallbackTitle;

  /// No description provided for @wdgGalFallbackBody.
  ///
  /// In en, this message translates to:
  /// **'Your launcher doesn\'t support adding widgets directly. Long press an empty spot on your home screen, tap Widgets, and find Kuber in the list.'**
  String get wdgGalFallbackBody;

  /// No description provided for @wdgDescNet.
  ///
  /// In en, this message translates to:
  /// **'This month\'s net, income and expense'**
  String get wdgDescNet;

  /// No description provided for @wdgDescAccount.
  ///
  /// In en, this message translates to:
  /// **'One account\'s balance'**
  String get wdgDescAccount;

  /// No description provided for @wdgDescSms.
  ///
  /// In en, this message translates to:
  /// **'Bank messages waiting to review'**
  String get wdgDescSms;

  /// No description provided for @wdgDescEvents.
  ///
  /// In en, this message translates to:
  /// **'EMIs, SIPs, reminders and more in the next 30 days'**
  String get wdgDescEvents;

  /// No description provided for @wdgDescRecent.
  ///
  /// In en, this message translates to:
  /// **'Your latest transactions'**
  String get wdgDescRecent;

  /// No description provided for @wdgDescQuick.
  ///
  /// In en, this message translates to:
  /// **'Up to 8 buttons you pick'**
  String get wdgDescQuick;

  /// No description provided for @wdgDescTrends.
  ///
  /// In en, this message translates to:
  /// **'Spending trend with 7D, 4W and 6M'**
  String get wdgDescTrends;

  /// No description provided for @wdgDescDonut.
  ///
  /// In en, this message translates to:
  /// **'This month\'s spending by category'**
  String get wdgDescDonut;

  /// No description provided for @wdgDescBudget.
  ///
  /// In en, this message translates to:
  /// **'Top budgets and how close they are to the limit'**
  String get wdgDescBudget;

  /// No description provided for @wdgDescNotes.
  ///
  /// In en, this message translates to:
  /// **'Recent notes with Add note'**
  String get wdgDescNotes;

  /// No description provided for @proCardExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore Pro features'**
  String get proCardExplore;

  /// No description provided for @shakeTitle.
  ///
  /// In en, this message translates to:
  /// **'Shake to add'**
  String get shakeTitle;

  /// No description provided for @shakeSub.
  ///
  /// In en, this message translates to:
  /// **'Shake your phone to add a transaction'**
  String get shakeSub;

  /// No description provided for @shakeKw.
  ///
  /// In en, this message translates to:
  /// **'shake add transaction motion sensor gesture'**
  String get shakeKw;

  /// No description provided for @shakePermTitle.
  ///
  /// In en, this message translates to:
  /// **'Motion sensor'**
  String get shakePermTitle;

  /// No description provided for @shakePermDesc.
  ///
  /// In en, this message translates to:
  /// **'No permission needed. Used for Shake to add, only while Kuber is open and the setting is on. Nothing is recorded or stored.'**
  String get shakePermDesc;

  /// No description provided for @shakeOn.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get shakeOn;

  /// No description provided for @shakeOff.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get shakeOff;

  /// No description provided for @addSetFieldsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fields Kuber fills in'**
  String get addSetFieldsLabel;

  /// No description provided for @v711ShakeIntensity.
  ///
  /// In en, this message translates to:
  /// **'Vibration intensity'**
  String get v711ShakeIntensity;

  /// No description provided for @v711ShakeIntensityOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get v711ShakeIntensityOff;

  /// No description provided for @v711ShakeIntensityLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get v711ShakeIntensityLight;

  /// No description provided for @v711ShakeIntensityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get v711ShakeIntensityMedium;

  /// No description provided for @v711ShakeIntensityStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get v711ShakeIntensityStrong;

  /// No description provided for @v711HomeMore.
  ///
  /// In en, this message translates to:
  /// **'+ {count} more →'**
  String v711HomeMore(int count);

  /// No description provided for @v711WelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get v711WelcomeBack;

  /// No description provided for @v711WelcomeDashLine.
  ///
  /// In en, this message translates to:
  /// **'Charts and tiles, your way.'**
  String get v711WelcomeDashLine;

  /// No description provided for @v711ProTakeMeThere.
  ///
  /// In en, this message translates to:
  /// **'Take me there'**
  String get v711ProTakeMeThere;

  /// No description provided for @v711ProAnalyticsName.
  ///
  /// In en, this message translates to:
  /// **'Advanced Analytics'**
  String get v711ProAnalyticsName;

  /// No description provided for @v711ProAnalyticsDesc.
  ///
  /// In en, this message translates to:
  /// **'Go beyond the basic charts. See how your money moves over time and where it is heading.'**
  String get v711ProAnalyticsDesc;

  /// No description provided for @v711ProAnalyticsP1.
  ///
  /// In en, this message translates to:
  /// **'Trends across weeks, months and years'**
  String get v711ProAnalyticsP1;

  /// No description provided for @v711ProAnalyticsP2.
  ///
  /// In en, this message translates to:
  /// **'Cash flow and forecast views'**
  String get v711ProAnalyticsP2;

  /// No description provided for @v711ProAnalyticsP3.
  ///
  /// In en, this message translates to:
  /// **'Savings rate and financial health score'**
  String get v711ProAnalyticsP3;

  /// No description provided for @v711ProAnalyticsP4.
  ///
  /// In en, this message translates to:
  /// **'Unusual spending spotted for you'**
  String get v711ProAnalyticsP4;

  /// No description provided for @v711ProDashboardName.
  ///
  /// In en, this message translates to:
  /// **'Custom Dashboard'**
  String get v711ProDashboardName;

  /// No description provided for @v711ProDashboardDesc.
  ///
  /// In en, this message translates to:
  /// **'Build your own views of your money. Pick filters and charts once, then save them to reopen any time.'**
  String get v711ProDashboardDesc;

  /// No description provided for @v711ProDashboardP1.
  ///
  /// In en, this message translates to:
  /// **'Filter by account, category, tag or amount'**
  String get v711ProDashboardP1;

  /// No description provided for @v711ProDashboardP2.
  ///
  /// In en, this message translates to:
  /// **'Choose the charts you want to see'**
  String get v711ProDashboardP2;

  /// No description provided for @v711ProDashboardP3.
  ///
  /// In en, this message translates to:
  /// **'Save dashboards and reopen them later'**
  String get v711ProDashboardP3;

  /// No description provided for @v711ProDashboardP4.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your phone'**
  String get v711ProDashboardP4;

  /// No description provided for @v711ProSmsName.
  ///
  /// In en, this message translates to:
  /// **'SMS Import'**
  String get v711ProSmsName;

  /// No description provided for @v711ProSmsDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn bank messages into transactions. Kuber reads SMS on your phone and nothing leaves it.'**
  String get v711ProSmsDesc;

  /// No description provided for @v711ProSmsP1.
  ///
  /// In en, this message translates to:
  /// **'Finds bank and card messages for you'**
  String get v711ProSmsP1;

  /// No description provided for @v711ProSmsP2.
  ///
  /// In en, this message translates to:
  /// **'Review each one before it is saved'**
  String get v711ProSmsP2;

  /// No description provided for @v711ProSmsP3.
  ///
  /// In en, this message translates to:
  /// **'Paste a single SMS any time, always free'**
  String get v711ProSmsP3;

  /// No description provided for @v711ProSmsP4.
  ///
  /// In en, this message translates to:
  /// **'Free: 5 imports a week. Pro: unlimited'**
  String get v711ProSmsP4;

  /// No description provided for @v711ProRemindersName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get v711ProRemindersName;

  /// No description provided for @v711ProRemindersDesc.
  ///
  /// In en, this message translates to:
  /// **'Never miss a bill, EMI or payment. Kuber nudges you at the time you pick.'**
  String get v711ProRemindersDesc;

  /// No description provided for @v711ProRemindersP1.
  ///
  /// In en, this message translates to:
  /// **'Pick a date and time'**
  String get v711ProRemindersP1;

  /// No description provided for @v711ProRemindersP2.
  ///
  /// In en, this message translates to:
  /// **'Repeat daily, weekly, monthly or yearly'**
  String get v711ProRemindersP2;

  /// No description provided for @v711ProRemindersP3.
  ///
  /// In en, this message translates to:
  /// **'Alerts come from your phone, no account'**
  String get v711ProRemindersP3;

  /// No description provided for @v711ProRemindersP4.
  ///
  /// In en, this message translates to:
  /// **'Edit or turn off any time'**
  String get v711ProRemindersP4;

  /// No description provided for @v711ProBackupsName.
  ///
  /// In en, this message translates to:
  /// **'Automatic Backups'**
  String get v711ProBackupsName;

  /// No description provided for @v711ProBackupsDesc.
  ///
  /// In en, this message translates to:
  /// **'Let Kuber save a backup on its own, so your data is safe without you remembering.'**
  String get v711ProBackupsDesc;

  /// No description provided for @v711ProBackupsP1.
  ///
  /// In en, this message translates to:
  /// **'Daily, weekly or monthly'**
  String get v711ProBackupsP1;

  /// No description provided for @v711ProBackupsP2.
  ///
  /// In en, this message translates to:
  /// **'Saved to the folder you choose'**
  String get v711ProBackupsP2;

  /// No description provided for @v711ProBackupsP3.
  ///
  /// In en, this message translates to:
  /// **'Choose how many recent copies to keep'**
  String get v711ProBackupsP3;

  /// No description provided for @v711ProBackupsP4.
  ///
  /// In en, this message translates to:
  /// **'Manual backups stay free for everyone'**
  String get v711ProBackupsP4;

  /// No description provided for @v711ProThemesName.
  ///
  /// In en, this message translates to:
  /// **'Custom themes'**
  String get v711ProThemesName;

  /// No description provided for @v711ProThemesDesc.
  ///
  /// In en, this message translates to:
  /// **'Make Kuber look like you. Pick from 17 themes, each in light, dark or pure black.'**
  String get v711ProThemesDesc;

  /// No description provided for @v711ProThemesP1.
  ///
  /// In en, this message translates to:
  /// **'17 themes to choose from'**
  String get v711ProThemesP1;

  /// No description provided for @v711ProThemesP2.
  ///
  /// In en, this message translates to:
  /// **'Light, dark and pure black for each'**
  String get v711ProThemesP2;

  /// No description provided for @v711ProThemesP3.
  ///
  /// In en, this message translates to:
  /// **'Preview a theme before you apply it'**
  String get v711ProThemesP3;

  /// No description provided for @v711ProThemesP4.
  ///
  /// In en, this message translates to:
  /// **'Kuber Signature stays free'**
  String get v711ProThemesP4;

  /// No description provided for @v711ProNotesName.
  ///
  /// In en, this message translates to:
  /// **'Kuber Notes'**
  String get v711ProNotesName;

  /// No description provided for @v711ProNotesDesc.
  ///
  /// In en, this message translates to:
  /// **'Jot down expenses and do quick math in the same place.'**
  String get v711ProNotesDesc;

  /// No description provided for @v711ProNotesP1.
  ///
  /// In en, this message translates to:
  /// **'Type a sum and see the answer'**
  String get v711ProNotesP1;

  /// No description provided for @v711ProNotesP2.
  ///
  /// In en, this message translates to:
  /// **'Lists and simple formatting'**
  String get v711ProNotesP2;

  /// No description provided for @v711ProNotesP3.
  ///
  /// In en, this message translates to:
  /// **'Pin, search and filter your notes'**
  String get v711ProNotesP3;

  /// No description provided for @v711ProNotesP4.
  ///
  /// In en, this message translates to:
  /// **'Free: 2 notes. Pro: unlimited'**
  String get v711ProNotesP4;

  /// No description provided for @v711ProAskName.
  ///
  /// In en, this message translates to:
  /// **'Ask Kuber'**
  String get v711ProAskName;

  /// No description provided for @v711ProAskDesc.
  ///
  /// In en, this message translates to:
  /// **'Ask about your money in plain words and get answers from your own data.'**
  String get v711ProAskDesc;

  /// No description provided for @v711ProAskP1.
  ///
  /// In en, this message translates to:
  /// **'Ask how much you spent on food'**
  String get v711ProAskP1;

  /// No description provided for @v711ProAskP2.
  ///
  /// In en, this message translates to:
  /// **'Add a transaction by chatting'**
  String get v711ProAskP2;

  /// No description provided for @v711ProAskP3.
  ///
  /// In en, this message translates to:
  /// **'Answers come from data on your phone'**
  String get v711ProAskP3;

  /// No description provided for @v711ProAskP4.
  ///
  /// In en, this message translates to:
  /// **'Free: 5 questions a week. Pro: unlimited'**
  String get v711ProAskP4;

  /// No description provided for @v711ProCardsName.
  ///
  /// In en, this message translates to:
  /// **'Kuber Cards'**
  String get v711ProCardsName;

  /// No description provided for @v711ProCardsDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your cards in an encrypted vault, locked behind your own PIN.'**
  String get v711ProCardsDesc;

  /// No description provided for @v711ProCardsP1.
  ///
  /// In en, this message translates to:
  /// **'Encrypted and stored only on your phone'**
  String get v711ProCardsP1;

  /// No description provided for @v711ProCardsP2.
  ///
  /// In en, this message translates to:
  /// **'Locked with your own PIN'**
  String get v711ProCardsP2;

  /// No description provided for @v711ProCardsP3.
  ///
  /// In en, this message translates to:
  /// **'Every card in one place'**
  String get v711ProCardsP3;

  /// No description provided for @v711ProCardsP4.
  ///
  /// In en, this message translates to:
  /// **'Free: 2 cards. Pro: unlimited'**
  String get v711ProCardsP4;

  /// No description provided for @v711ProCoreName.
  ///
  /// In en, this message translates to:
  /// **'Core features'**
  String get v711ProCoreName;

  /// No description provided for @v711ProCoreDesc.
  ///
  /// In en, this message translates to:
  /// **'The things you use every day are free for everyone, and they stay that way.'**
  String get v711ProCoreDesc;

  /// No description provided for @v711ProCoreP1.
  ///
  /// In en, this message translates to:
  /// **'Transactions, accounts and budgets'**
  String get v711ProCoreP1;

  /// No description provided for @v711ProCoreP2.
  ///
  /// In en, this message translates to:
  /// **'History, categories and tags'**
  String get v711ProCoreP2;

  /// No description provided for @v711ProCoreP3.
  ///
  /// In en, this message translates to:
  /// **'Basic analytics, export and manual backup'**
  String get v711ProCoreP3;

  /// No description provided for @v711ProCoreP4.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets and app lock'**
  String get v711ProCoreP4;

  /// No description provided for @v711SearchBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get v711SearchBack;

  /// No description provided for @v711SearchSavedCalcs.
  ///
  /// In en, this message translates to:
  /// **'Saved calculations'**
  String get v711SearchSavedCalcs;

  /// No description provided for @v711SearchBills.
  ///
  /// In en, this message translates to:
  /// **'Bill splits'**
  String get v711SearchBills;

  /// No description provided for @v711SearchNoteText.
  ///
  /// In en, this message translates to:
  /// **'Note text'**
  String get v711SearchNoteText;

  /// No description provided for @v711HistoryCancelSearch.
  ///
  /// In en, this message translates to:
  /// **'Cancel search'**
  String get v711HistoryCancelSearch;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bn',
    'en',
    'hi',
    'kn',
    'ml',
    'mr',
    'pa',
    'ta',
    'te',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
