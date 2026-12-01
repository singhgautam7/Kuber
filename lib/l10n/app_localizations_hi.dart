// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get continueLabel => 'जारी रखें';

  @override
  String get cancelLabel => 'रद्द करें';

  @override
  String get saveLabel => 'सहेजें';

  @override
  String get editLabel => 'संपादित करें';

  @override
  String get deleteLabel => 'हटाएं';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get skip => 'छोड़ें';

  @override
  String get search => 'खोजें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get starting => 'शुरू हो रहा है...';

  @override
  String get yourMoneyYourRules => 'आपका पैसा।\nआपके नियम।';

  @override
  String get onboardingPage1Description =>
      'एक खर्च प्रबंधक जो आपके डिवाइस पर रहता है। कोई क्लाउड नहीं, कोई साइनअप नहीं, कोई समझौता नहीं.';

  @override
  String offlineFirstBadge(String version) {
    return 'ऑफ़लाइन-फ़र्स्ट · $version';
  }

  @override
  String get recurringModule => 'आवर्ती खर्च';

  @override
  String get makeItYours => 'इसे अपना बनाएं।';

  @override
  String get threeQuickChoices => 'तीन त्वरित विकल्प और आप तैयार हैं।';

  @override
  String get yourName => 'आपका नाम';

  @override
  String get currency => 'मुद्रा';

  @override
  String get theme => 'थीम';

  @override
  String get language => 'भाषा';

  @override
  String get namePlaceholder => 'आपका नाम';

  @override
  String get nameRequired => 'कृपया अपना नाम दर्ज करें';

  @override
  String get nameTooLong => 'नाम 15 वर्णों या उससे कम का होना चाहिए';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsSubtitle =>
      'कुबेर आपके लिए कैसा दिखता है, महसूस होता है और व्यवहार करता है, इसे अनुकूलित करें।';

  @override
  String get profileSection => 'प्रोफ़ाइल';

  @override
  String get profileDescription => 'कुबेर आपको कैसे जानता है।';

  @override
  String get yourNameLabel => 'आपका नाम';

  @override
  String get userNameUpdated => 'नाम अपडेट किया गया';

  @override
  String get appearanceSection => 'दिखावट';

  @override
  String get appearanceDescription => 'कुबेर आपको कैसा दिखता है।';

  @override
  String get themeLabel => 'थीम';

  @override
  String get themeSubtitle => 'लाइट, डार्क, या अपने फ़ोन से मिलान करें';

  @override
  String get bottomNavLabel => 'निचला नेविगेशन';

  @override
  String get bottomNavSubtitle => 'मानक बार या फ्लोटिंग पिल';

  @override
  String get moreTabLayoutLabel => 'अधिक टैब लेआउट';

  @override
  String get moreTabLayoutSubtitle => 'सरल सूची या आधुनिक लेआउट';

  @override
  String get widgetsSection => 'विजेट्स';

  @override
  String get widgetsDescription => 'चुनें कि होम और विश्लेषण पर क्या दिखाई दे।';

  @override
  String get homeWidgetsLabel => 'होम विजेट्स';

  @override
  String homeWidgetsSubtitle(String count) {
    return '$count सक्षम · पुनर्व्यवस्थित करने के लिए खींचें';
  }

  @override
  String get analyticsWidgetsLabel => 'विश्लेषण विजेट्स';

  @override
  String analyticsWidgetsSubtitle(String count) {
    return '$count सक्षम · पुनर्व्यवस्थित करने के लिए खींचें';
  }

  @override
  String get moneyDisplaySection => 'पैसे का प्रदर्शन';

  @override
  String get moneyDisplayDescription =>
      'ऐप में मुद्रा और राशियाँ कैसे दिखाई देती हैं।';

  @override
  String get currencyLabel => 'मुद्रा';

  @override
  String get currencySubtitle => 'राशियों पर दिखाई देने वाला प्रतीक और कोड';

  @override
  String get numberFormatLabel => 'संख्या प्रारूप';

  @override
  String get numberFormatSubtitle =>
      'भारतीय (1,23,000) या अंतर्राष्ट्रीय (123,000)';

  @override
  String get transactionsSection => 'लेन-देन';

  @override
  String get transactionsDescription =>
      'नए प्रविष्टियाँ जोड़ते समय आपके डिफ़ॉल्ट।';

  @override
  String get defaultAccountLabel => 'डिफ़ॉल्ट खाता';

  @override
  String get defaultAccountSubtitle => 'त्वरित जोड़ते समय पूर्व-चयनित';

  @override
  String get horizontalSwipeLabel => 'क्षैतिज स्वाइप';

  @override
  String get horizontalSwipeSubtitle =>
      'बाएं या दाएं स्वाइप करने पर क्या होता है';

  @override
  String get privacySecuritySection => 'गोपनीयता और सुरक्षा';

  @override
  String get privacySecurityDescription =>
      'अपने नंबरों को निजी रखें और अपने ऐप को लॉक रखें।';

  @override
  String get privacyModeLabel => 'गोपनीयता मोड';

  @override
  String get privacyModeSubtitle => 'सभी शेष और राशियाँ छिपाएँ';

  @override
  String get biometricLockLabel => 'बायोमेट्रिक लॉक';

  @override
  String get biometricLockSubtitle => 'फेसआईडी या फिंगरप्रिंट से अनलॉक करें';

  @override
  String get aboutSection => 'के बारे में';

  @override
  String get aboutDescription =>
      'कुबेर और इसके पीछे के व्यक्ति के बारे में जानें।';

  @override
  String get aboutKuberLabel => 'कुबेर के बारे में';

  @override
  String get aboutKuberSubtitle => 'दृष्टिकोण, उत्पत्ति और डेवलपर का एक पत्र';

  @override
  String get clearDefault => 'डिफ़ॉल्ट साफ़ करें';

  @override
  String get defaultAccountCleared => 'डिफ़ॉल्ट खाता साफ़ कर दिया गया';

  @override
  String get noAccountsFound => 'कोई खाता नहीं मिला।';

  @override
  String get biometricNotAvailable =>
      'डिवाइस प्रमाणीकरण उपलब्ध या सेट अप नहीं है';

  @override
  String get biometricEnabledMsg => 'बायोमेट्रिक लॉक सक्षम';

  @override
  String get biometricDisabledMsg => 'बायोमेट्रिक लॉक अक्षम';

  @override
  String get updateNameTitle => 'नाम अपडेट करें';

  @override
  String get enterNameHint => 'नाम दर्ज करें';

  @override
  String get saveBtn => 'सहेजें';

  @override
  String get themeLightChoice => 'लाइट';

  @override
  String get themeDarkChoice => 'डार्क';

  @override
  String get themeSystemChoice => 'सिस्टम';

  @override
  String get themeSubtitleLight => 'चमकीली सतहें, डार्क टेक्स्ट';

  @override
  String get themeSubtitleDark => 'काली सतहें, लाइट टेक्स्ट';

  @override
  String get themeSubtitleSystem => 'अपने फ़ोन की सेटिंग का पालन करें';

  @override
  String get navClassicChoice => 'क्लासिक';

  @override
  String get navModernChoice => 'आधुनिक';

  @override
  String get navSubtitleClassic => 'मानक बार';

  @override
  String get navSubtitleModern => 'फ्लोटिंग पिल';

  @override
  String get navFuturisticChoice => 'फ्यूचरिस्टिक';

  @override
  String get navSubtitleFuturistic => 'सक्रिय पर लेबल';

  @override
  String get numFormatIndian => 'भारतीय';

  @override
  String get numFormatInternational => 'अंतर्राष्ट्रीय';

  @override
  String get swipeChangeTabs => 'टैब बदलें';

  @override
  String get swipeRowActions => 'पंक्ति क्रियाएँ';

  @override
  String get swipeSubtitleChangeTabs =>
      'स्क्रीन पर स्वाइप करके मुख्य ऐप अनुभागों के बीच तेज़ी से स्विच करें';

  @override
  String get swipeSubtitleRowActions =>
      'व्यक्तिगत इतिहास आइटम पर स्वाइप करके संपादित करें या हटाएं जैसी त्वरित क्रियाएं करें';

  @override
  String spentTodayInsight(String amount, String diff, String avg) {
    return 'आपने आज $amount खर्च किए, जो आपके 30 दिनों के दैनिक औसत $avg से $diff अधिक है';
  }

  @override
  String weekdayPatternInsight(String highest, String dayName, String median) {
    return 'आप आमतौर पर $dayName को $highest खर्च करते हैं, जबकि अन्य दिनों में $median';
  }

  @override
  String topCategoryInsight(String pct, String catName, String amount) {
    return '$pct% खर्च $catName ($amount) पर जाता है';
  }

  @override
  String categoryTrendInsight(String catName, String change) {
    return '$catName खर्च पिछले महीने की तुलना में $change है';
  }

  @override
  String monthComparisonInsight(String change) {
    return 'खर्च पिछले महीने की इस अवधि की तुलना में $change है';
  }

  @override
  String weekendVsWeekdayInsight(String weekend, String weekday) {
    return 'सप्ताहांत के लेनदेन का औसत $weekend है, जबकि कार्यदिवसों में $weekday';
  }

  @override
  String biggestExpenseInsight(String name, String amount, String ratio) {
    return '$name ($amount) आपके विशिष्ट खर्च से $ratio गुना था';
  }

  @override
  String get savingsTrendPositive =>
      'आप इस महीने पैसे बचा रहे हैं। इसे जारी रखें!';

  @override
  String savingsTrendInsight(String change) {
    return 'बचत पिछले महीने की तुलना में $change है';
  }

  @override
  String savingsTrendDipInsight(String change) {
    return 'बचत पिछले महीने की तुलना में $change कम हुई';
  }

  @override
  String recurringBurdenInsight(String pct) {
    return 'खर्च का $pct आवर्ती लेनदेन से है';
  }

  @override
  String streakInsight(String streak) {
    return 'आज से पहले $streak-दिन का खर्च-मुक्त सिलसिला!';
  }

  @override
  String spendingFasterInsight(String weekStr, String diffStr, String baseStr) {
    return 'आप इस सप्ताह $weekStr/दिन खर्च कर रहे हैं, जो आपके सामान्य $baseStr/दिन से $diffStr तेज़ है';
  }

  @override
  String categoryConcentrationInsight(String pctStr, String amtStr) {
    return 'आपके खर्च का $pctStr ($amtStr) केवल 3 श्रेणियों में जाता है';
  }

  @override
  String loanEmiTotalInsight(String amount) {
    return 'ऋण ईएमआई इस महीने कुल मिलाकर $amount है';
  }

  @override
  String loanPayoffCountdownInsight(
    String name,
    String months,
    String pluralSuffix,
  ) {
    return '$name भुगतान पूरा होने में लगभग $months महीने$pluralSuffix बचे हैं';
  }

  @override
  String loanInterestPaidInsight(String amount) {
    return 'अब तक भुगतान किया गया कुल ऋण ब्याज $amount है';
  }

  @override
  String ledgerOutstandingInsight(String receive, String owe) {
    return 'उधार लेनदेन का कुल योग: आपको $receive मिलने हैं और आपको $owe देने हैं';
  }

  @override
  String ledgerOldestOpenInsight(String personName, String ageDays) {
    return '$personName की सबसे पुरानी खुली प्रविष्टि $ageDays दिनों की है';
  }

  @override
  String investmentPortfolioChangeInsight(String amount) {
    return 'आपका पोर्टफोलियो निवेशित मूल्य की तुलना में $amount पर है';
  }

  @override
  String investmentTopPerformerInsight(String name, String pct) {
    return '$name $pct लाभ के साथ आपका शीर्ष प्रदर्शनकर्ता है';
  }

  @override
  String investmentPeriodInvestedInsight(String amount) {
    return 'आपने इस महीने $amount निवेश किए';
  }

  @override
  String get fallbackTipInsight =>
      'स्मार्ट अंतर्दृष्टि अनलॉक करने के लिए लेनदेन जोड़ना शुरू करें';

  @override
  String fallbackTotalInsight(String amount) {
    return 'आपने पिछले 30 दिनों में $amount खर्च किए हैं';
  }

  @override
  String get spentLastWeek => 'पिछले सप्ताह खर्च किया';

  @override
  String spentLastMonth(String month) {
    return '$month में खर्च किया';
  }

  @override
  String spentLastYear(String year) {
    return '$year में खर्च किया';
  }

  @override
  String averageDay(String amount) {
    return 'औसत लगभग $amount प्रतिदिन';
  }

  @override
  String biggestDay(String day, String amount) {
    return '$day आपका सबसे बड़ा दिन था, जिसमें $amount खर्च हुए';
  }

  @override
  String savedEarned(String pct) {
    return 'आपने अपनी कमाई का $pct% बचाया';
  }

  @override
  String biggestSingleSpend(String name, String category) {
    return 'सबसे बड़ा एकल खर्च $category पर $name था';
  }

  @override
  String get spentLess => 'आपने पहले से कम खर्च किया';

  @override
  String get spentMore => 'आपने पहले से अधिक खर्च किया';

  @override
  String get comparedTitle => 'तुलना';

  @override
  String get comparedLess => 'आपने पहले से कम खर्च किया';

  @override
  String get comparedMore => 'आपने पहले से अधिक खर्च किया';

  @override
  String deltaLess(String amount, String label) {
    return '$label की तुलना में $amount कम';
  }

  @override
  String deltaMore(String amount, String label) {
    return '$label की तुलना में $amount अधिक';
  }

  @override
  String get monthlyEmi => 'मासिक ईएमआई';

  @override
  String get principal => 'मूलधन';

  @override
  String get lender => 'ऋणदाता';

  @override
  String ledgerOwesYou(String person, String amount) {
    return '$person को आपको $amount देने हैं';
  }

  @override
  String ledgerYouOwe(String person, String amount) {
    return 'आपको $person को $amount देने हैं';
  }

  @override
  String get ledgerEntryOpen => 'यह प्रविष्टि अभी भी खुली है।';

  @override
  String get portfolioCheck => 'पोर्टफोलियो जांच';

  @override
  String get investedLabel => 'निवेशित';

  @override
  String get currentValueLabel => 'वर्तमान मूल्य';

  @override
  String get welcomeTitle => 'कुबेर में आपका स्वागत है';

  @override
  String get welcomeSubtitle =>
      'इंस्टॉल करने के लिए धन्यवाद। आपका पैसा, खूबसूरती से ट्रैक किया गया।';

  @override
  String get basicsTitle => 'हर रुपये को ट्रैक करें';

  @override
  String get basicsSubtitle =>
      'खर्च, आय, स्थानान्तरण और बजट, सब एक ही स्थान पर।';

  @override
  String get beyondBasicsTitle => 'यहाँ और भी बहुत कुछ है';

  @override
  String get beyondBasicsSubtitle =>
      'उधार लेना-देना, ईएमआई, निवेश और उपयोगी कैलकुलेटर।';

  @override
  String get spaceIsYoursTitle => 'आपकी धन कहानियां';

  @override
  String get spaceIsYoursSubtitle =>
      'आपके खर्च के बारे में रीकैप और हाइलाइट्स ठीक यहीं दिखाई देंगे।';

  @override
  String get spentYesterday => 'कल खर्च किए';

  @override
  String topSpend(String name, String category) {
    return 'सबसे बड़ा खर्च: $category पर $name';
  }

  @override
  String get topCategories => 'मुख्य श्रेणियां';

  @override
  String get noSpendDay => 'बिना खर्च का दिन। बहुत बढ़िया।';

  @override
  String noSpendStreak(String streak) {
    return 'यह लगातार $streak दिनों से बिना खर्च का सिलसिला है';
  }

  @override
  String noSpendStreakEnded(String streak) {
    return 'आपका $streak दिनों का बिना खर्च का सिलसिला समाप्त हो गया';
  }

  @override
  String get dailyRecapHeader => 'दैनिक';

  @override
  String get weeklyRecapHeader => 'साप्ताहिक सारांश';

  @override
  String get monthlyRecapHeader => 'मासिक सारांश';

  @override
  String get yearlyRecapHeader => 'वार्षिक समीक्षा';

  @override
  String get highlightHeader => 'मुख्य आकर्षण';

  @override
  String get loansHeader => 'ऋण';

  @override
  String get ledgerHeader => 'उधार-लेनदेन';

  @override
  String get investmentsHeader => 'निवेश';

  @override
  String averageMonth(String amount) {
    return 'औसत लगभग $amount प्रति माह';
  }

  @override
  String biggestMonth(String month, String amount) {
    return '$month आपका सबसे बड़ा महीना था, जिसमें $amount खर्च हुए';
  }

  @override
  String get lessLabel => 'कम';

  @override
  String get moreLabel => 'अधिक';

  @override
  String get theWeekBefore => 'पिछले सप्ताह';

  @override
  String aboveAverage(String amount) {
    return 'आपके 30 दिनों के औसत से $amount अधिक';
  }

  @override
  String belowAverage(String amount) {
    return 'आपके 30 दिनों के औसत से $amount कम';
  }

  @override
  String get toLabel => 'से';

  @override
  String throughPeriod(String date) {
    return '$date तक';
  }

  @override
  String get thisWeek => 'इस सप्ताह';

  @override
  String get previousWeek => 'पिछले सप्ताह';

  @override
  String get thisMonth => 'इस महीने';

  @override
  String get previousMonth => 'पिछले महीने';

  @override
  String get thisYear => 'इस वर्ष';

  @override
  String get previousYear => 'पिछले वर्ष';

  @override
  String get uncategorized => 'वर्गीकृत नहीं';

  @override
  String get chooseAppLanguage => 'ऐप की भाषा चुनें';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get searchLanguage => 'भाषा खोजें';

  @override
  String get noLanguagesFound => 'कोई भाषा नहीं मिली';

  @override
  String get appearanceCategory => 'दिखावट';

  @override
  String get moneyDisplayCategory => 'पैसे का प्रदर्शन';

  @override
  String get transactionsCategory => 'लेन-देन';

  @override
  String get notSet => 'सेट नहीं है';

  @override
  String get setYourName => 'अपना नाम सेट करें';

  @override
  String get simpleLabel => 'सरल';

  @override
  String get creditCardLabel => 'क्रेडिट कार्ड';

  @override
  String get bankCashLabel => 'बैंक / नकद';

  @override
  String setAsDefault(String name) {
    return '$name को डिफ़ॉल्ट के रूप में सेट किया गया';
  }

  @override
  String get nameSheetHint => 'उदा. गौतम';

  @override
  String get doneLabel => 'हो गया';

  @override
  String get moreTabSimpleSubtitle =>
      'कार्ड्स की एक समान सूची। परिचित और अनुमानित।';

  @override
  String get moreTabModernSubtitle =>
      'हीरो आइटम, टाइल ग्रिड और संक्षिप्त सूचियाँ। हर सेक्शन के अनुसार अलग।';

  @override
  String get selectCurrency => 'मुद्रा चुनें';

  @override
  String get searchCurrencyHint => 'नाम, कोड या चिह्न से खोजें…';

  @override
  String get noCurrenciesFound => 'कोई मुद्रा नहीं मिली';

  @override
  String get welcomeHeader => 'स्वागत';

  @override
  String get basicsHeader => 'मूल बातें';

  @override
  String get beyondBasicsHeader => 'मूल बातों से आगे';

  @override
  String get spaceIsYoursHeader => 'यह जगह आपकी है';

  @override
  String get homeSubtitle1 => 'आइए अपने पैसे का समझदारी से प्रबंधन करें';

  @override
  String get homeSubtitle2 => 'हर दिन, हर रुपये पर नज़र रखें';

  @override
  String get homeSubtitle3 => 'अपने वित्त पर नियंत्रण रखें';

  @override
  String get homeSubtitle4 => 'आपका बटुआ बाद में आपका शुक्रिया करेगा';

  @override
  String get homeSubtitle5 => 'छोटी बचत, बड़े परिणाम';

  @override
  String get homeSubtitle6 => 'हर लेन-देन मायने रखता है';

  @override
  String get homeSubtitle7 => 'स्मार्ट मनी आदतें बनाना';

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get errorLabel => 'त्रुटि';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String get netLabel => 'शुद्ध';

  @override
  String get spendingAnalysisEmpty =>
      'पिछले 7 दिनों में कोई आय या व्यय लेन-देन नहीं। अपना खर्च विश्लेषण यहाँ देखने के लिए एक लेन-देन जोड़ें।\n\nनोट: ट्रांसफर शामिल नहीं हैं।';

  @override
  String get notificationsTooltip => 'सूचनाएँ';

  @override
  String get askKuber => 'कुबेर से पूछें';

  @override
  String get privacyModeOn => 'निजता मोड: चालू';

  @override
  String get privacyModeOff => 'निजता मोड: बंद';

  @override
  String get accountsLabel => 'खाते';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get outstandingLabel => 'बकाया';

  @override
  String get availableLabel => 'उपलब्ध';

  @override
  String get bankLabel => 'बैंक';

  @override
  String get walletLabel => 'वॉलेट';

  @override
  String get cashLabel => 'नकद';

  @override
  String get usedLabel => 'उपयोग';

  @override
  String get limitLabel => 'सीमा';

  @override
  String get recurringHeader => 'आवर्ती';

  @override
  String get statusProcessed => 'संसाधित';

  @override
  String get statusPending => 'लंबित';

  @override
  String get statusScheduled => 'निर्धारित';

  @override
  String get quickAddInvalidAmount =>
      'एक मान्य राशि दर्ज करें (उदा. 200 on coffee)';

  @override
  String quickAddNoAccountNamed(String name) {
    return '\"$name\" नाम का कोई खाता नहीं मिला';
  }

  @override
  String get quickAddCouldNotResolveCategory => 'श्रेणी का समाधान नहीं हो सका';

  @override
  String quickAddAdded(String amount, String category) {
    return '$amount $category में जोड़ा गया';
  }

  @override
  String get noAccountFoundTitle => 'कोई खाता नहीं मिला';

  @override
  String noAccountMatchedBody(String hint) {
    return '\"$hint\" से कोई खाता मेल नहीं खाया और कोई डिफ़ॉल्ट खाता सेट नहीं है। Quick Add उपयोग करने के लिए सेटिंग्स में एक डिफ़ॉल्ट खाता सेट करें।';
  }

  @override
  String get noDefaultAccountBody =>
      'कोई डिफ़ॉल्ट खाता सेट नहीं है। Quick Add उपयोग करने के लिए सेटिंग्स में एक सेट करें।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get quickAddTitle => 'क्विक ऐड (बीटा)';

  @override
  String get quickAddInfoTitle => 'क्विक ऐड';

  @override
  String get quickAddInfoDesc =>
      'प्राकृतिक भाषा का उपयोग करके तुरंत खर्च दर्ज करें। कोई फ़ॉर्म नहीं, कोई टैपिंग नहीं। बस टाइप करें कि आपने क्या खर्च किया और बाकी कुबेर समझ लेगा।';

  @override
  String get quickAddBasicAmount => 'मूल राशि';

  @override
  String get quickAddBasicAmountDesc =>
      '\"250\" या \"₹250\" General श्रेणी में ₹250 जोड़ता है।';

  @override
  String get quickAddWithCategory => 'श्रेणी के साथ';

  @override
  String get quickAddWithCategoryDesc =>
      '\"250 on food\", \"150 in gaming\", \"300 for rent\" किसी मौजूदा श्रेणी से जोड़ता है या नई बनाता है।';

  @override
  String get quickAddWithAccount => 'खाते के साथ';

  @override
  String get quickAddWithAccountDesc =>
      '\"150 for uber from hdfc\" आपके HDFC खाते को नाम से मिलाता है।';

  @override
  String get quickAddActionWords => 'क्रिया शब्द';

  @override
  String get quickAddActionWordsDesc =>
      '\"Add 200 on coffee\", \"Log 500 for groceries\", \"Create 1000 in savings\" - आरंभिक क्रिया शब्द अपने आप हटा दिए जाते हैं।';

  @override
  String get quickAddDefaultAccountInfo => 'डिफ़ॉल्ट खाता';

  @override
  String get quickAddDefaultAccountInfoDesc =>
      'हर बार \"from ...\" टाइप करने से बचने के लिए सेटिंग्स में एक डिफ़ॉल्ट खाता सेट करें।';

  @override
  String get quickAddHint => 'उदा. 250 on groceries from HDFC';

  @override
  String get spendingPattern => 'खर्च का पैटर्न';

  @override
  String get avgDaily => 'औसत दैनिक';

  @override
  String get last90Days => 'पिछले 90 दिन';

  @override
  String get statThisMonth => 'इस महीने';

  @override
  String statDays(String days) {
    return '$days दिन';
  }

  @override
  String get projectedLabel => 'अनुमानित';

  @override
  String get endOfMonth => 'महीने के अंत तक';

  @override
  String get budgetSnapshot => 'बजट झलक';

  @override
  String get budgetExceeded => 'पार हो गया';

  @override
  String get budgetHighUsage => 'अधिक उपयोग';

  @override
  String get budgetNearLimit => 'सीमा के करीब';

  @override
  String get budgetOnTrack => 'सही राह पर';

  @override
  String get categoryLabel => 'श्रेणी';

  @override
  String budgetRemaining(String amount) {
    return '$amount शेष';
  }

  @override
  String get recentTransactions => 'हाल के लेन-देन';

  @override
  String get noTransactionsYet => 'अभी तक कोई लेन-देन नहीं';

  @override
  String get smartInsights => 'स्मार्ट जानकारी';

  @override
  String get smartInsightsEmpty =>
      'अपने वित्त के बारे में जानकारी अनलॉक करने के लिए\nलेन-देन जोड़ते रहें।';

  @override
  String get insightLabelWeekdayPattern => 'साप्ताहिक पैटर्न';

  @override
  String get insightLabelTopCategory => 'शीर्ष श्रेणी';

  @override
  String get insightLabelCategoryTrend => 'श्रेणी रुझान';

  @override
  String get insightLabelMonthTrend => 'मासिक रुझान';

  @override
  String get insightLabelWeekendPattern => 'सप्ताहांत पैटर्न';

  @override
  String get insightLabelBigExpense => 'बड़ा खर्च';

  @override
  String get insightLabelSavings => 'बचत';

  @override
  String get insightLabelRecurring => 'आवर्ती';

  @override
  String get insightLabelStreak => 'श्रृंखला';

  @override
  String get insightLabelToday => 'आज';

  @override
  String get insightLabelThisWeek => 'इस सप्ताह';

  @override
  String get insightLabelDidYouKnow => 'क्या आप जानते हैं';

  @override
  String get insightLabelLoans => 'ऋण';

  @override
  String get insightLabelLoanInterest => 'ऋण ब्याज';

  @override
  String get insightLabelLendBorrow => 'उधार / कर्ज';

  @override
  String get insightLabelInvestments => 'निवेश';

  @override
  String get insightLabelTopInvestment => 'शीर्ष निवेश';

  @override
  String get insightLabelSummary => 'सारांश';

  @override
  String get insightLabelTip => 'सुझाव';

  @override
  String get weekdayMonday => 'सोमवार';

  @override
  String get weekdayTuesday => 'मंगलवार';

  @override
  String get weekdayWednesday => 'बुधवार';

  @override
  String get weekdayThursday => 'गुरुवार';

  @override
  String get weekdayFriday => 'शुक्रवार';

  @override
  String get weekdaySaturday => 'शनिवार';

  @override
  String get weekdaySunday => 'रविवार';

  @override
  String get historyTitle => 'लेन-देन\nइतिहास';

  @override
  String get historyDescription => 'आपके पिछले खर्च, आय और ट्रांसफर';

  @override
  String get exportLabel => 'निर्यात';

  @override
  String get expLabel => 'व्यय';

  @override
  String get incLabel => 'आय';

  @override
  String get showingLabel => 'दिखा रहे हैं';

  @override
  String get transactionsLabel => 'लेन-देन';

  @override
  String get noTransactionsFound => 'कोई लेन-देन नहीं मिला';

  @override
  String get startTrackingExpenses => 'अपने खर्चों को ट्रैक करना शुरू करें';

  @override
  String get adjustSearchFilters => 'अपनी खोज या फ़िल्टर समायोजित करके देखें';

  @override
  String get addTransaction => 'लेन-देन जोड़ें';

  @override
  String selectedCount(String count) {
    return '$count चयनित';
  }

  @override
  String deleteTransactionsConfirm(String count) {
    return '$count लेन-देन हटाएं?';
  }

  @override
  String get actionCannotBeUndone => 'इस क्रिया को पूर्ववत नहीं किया जा सकता।';

  @override
  String transactionsDeleted(String count) {
    return '$count लेन-देन हटाए गए';
  }

  @override
  String tagsMoreCount(String count) {
    return '+$count और';
  }

  @override
  String get accountCorrectionSubtitle => 'खाता सुधार · विश्लेषण से बाहर';

  @override
  String get unknownLabel => 'अज्ञात';

  @override
  String get transferLabel => 'ट्रांसफर';

  @override
  String get adjustmentLabel => 'समायोजन';

  @override
  String get editTransfer => 'ट्रांसफर संपादित करें';

  @override
  String get editTransaction => 'लेन-देन संपादित करें';

  @override
  String get saveAndAddAnother => 'सहेजें और दूसरा जोड़ें';

  @override
  String get fromAccount => 'स्रोत खाता';

  @override
  String get toAccount => 'गंतव्य खाता';

  @override
  String get transactionNameHint => 'लेन-देन का नाम';

  @override
  String get categoryUpper => 'श्रेणी';

  @override
  String get selectLabel => 'चुनें';

  @override
  String get updateExpense => 'खर्च अपडेट करें';

  @override
  String get updateIncome => 'आय अपडेट करें';

  @override
  String get updateTransferBtn => 'ट्रांसफर अपडेट करें';

  @override
  String get saveExpense => 'खर्च सहेजें';

  @override
  String get saveIncome => 'आय सहेजें';

  @override
  String get saveTransferBtn => 'ट्रांसफर सहेजें';

  @override
  String get enterTransactionName => 'कृपया लेन-देन का नाम दर्ज करें';

  @override
  String get enterValidAmount => 'कृपया एक मान्य राशि दर्ज करें';

  @override
  String get selectCategoryError => 'कृपया एक श्रेणी चुनें';

  @override
  String get selectAccountError => 'कृपया एक खाता चुनें';

  @override
  String get selectSourceAccount => 'कृपया स्रोत खाता चुनें';

  @override
  String get selectDestinationAccount => 'कृपया गंतव्य खाता चुनें';

  @override
  String get accountsMustDiffer => 'स्रोत और गंतव्य खाते अलग होने चाहिए';

  @override
  String failedToSave(String error) {
    return 'सहेजने में विफल: $error';
  }

  @override
  String get addAnotherPrompt => 'लेन-देन सहेजा गया! दूसरा जोड़ें?';

  @override
  String get transactionUpdated => 'लेन-देन अपडेट किया गया';

  @override
  String get transactionSaved => 'लेन-देन सहेजा गया';

  @override
  String get transferUpdated => 'ट्रांसफर अपडेट किया गया';

  @override
  String get transferSaved => 'ट्रांसफर सहेजा गया';

  @override
  String get creditCardPayment => 'क्रेडिट कार्ड भुगतान';

  @override
  String get creditCardWithdrawal => 'क्रेडिट कार्ड निकासी';

  @override
  String get creditCardTransfer => 'क्रेडिट कार्ड ट्रांसफर';

  @override
  String get selectCategoryTitle => 'श्रेणी चुनें';

  @override
  String get searchCategories => 'श्रेणियाँ खोजें';

  @override
  String get noCategoriesFound => 'कोई श्रेणी नहीं मिली';

  @override
  String get ungrouped => 'असमूहीकृत';

  @override
  String get addNewCategory => 'नई श्रेणी जोड़ें';

  @override
  String get budgetExists => 'बजट मौजूद है';

  @override
  String get selectAccountTitle => 'खाता चुनें';

  @override
  String get chooseAccountSubtitle => 'इस लेन-देन के लिए खाता चुनें';

  @override
  String get noAccountsYet => 'अभी तक कोई खाता नहीं';

  @override
  String get addNewAccount => 'नया खाता जोड़ें';

  @override
  String get addNoteHint => 'एक नोट जोड़ें (वैकल्पिक)';

  @override
  String get tagsUpper => 'टैग';

  @override
  String get noTagsSelected => 'कोई टैग चयनित नहीं';

  @override
  String tagsSelectedCount(String count) {
    return '$count टैग चयनित';
  }

  @override
  String get dateTimeLabel => 'तारीख और समय';

  @override
  String get todayLabel => 'आज';

  @override
  String get yesterdayLabel => 'कल';

  @override
  String get expenseLabel => 'खर्च';

  @override
  String get incomeLabel => 'आय';

  @override
  String get budgetLabel => 'बजट';

  @override
  String get attachmentsLabel => 'अनुलग्नक';

  @override
  String get addImageOrPdf => 'छवि या PDF जोड़ें';

  @override
  String filesAttached(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ाइलें संलग्न',
      one: '1 फ़ाइल संलग्न',
    );
    return '$_temp0';
  }

  @override
  String get addAttachments => 'अनुलग्नक जोड़ें';

  @override
  String get max5mb => 'प्रति फ़ाइल अधिकतम 5MB';

  @override
  String get cameraLabel => 'कैमरा';

  @override
  String get galleryLabel => 'गैलरी';

  @override
  String get fileExceeds5mb => 'फ़ाइल 5MB सीमा से अधिक है';

  @override
  String failedToPickImage(String error) {
    return 'छवि चुनने में विफल: $error';
  }

  @override
  String get transactionDeleted => 'लेन-देन हटाया गया';

  @override
  String get transferDeleted => 'ट्रांसफर हटाया गया';

  @override
  String get undoLabel => 'पूर्ववत करें';

  @override
  String get transactionAmount => 'लेन-देन राशि';

  @override
  String get accountUpper => 'खाता';

  @override
  String get notesUpper => 'नोट्स';

  @override
  String get addedUsingPrompt => 'प्रॉम्प्ट से जोड़ा गया';

  @override
  String get attachedTags => 'संलग्न टैग';

  @override
  String get noneLabel => 'कोई नहीं';

  @override
  String get filtersUpper => 'फ़िल्टर';

  @override
  String get filterExpensesTooltip => 'खर्च फ़िल्टर करें';

  @override
  String get filterExp => 'व्यय';

  @override
  String get filterIncomeTooltip => 'आय फ़िल्टर करें';

  @override
  String get filterInc => 'आय';

  @override
  String get advancedFiltersTooltip => 'फ़िल्टर';

  @override
  String get clearFiltersTooltip => 'फ़िल्टर साफ़ करें';

  @override
  String get searchTransactionsTooltip => 'लेन-देन खोजें';

  @override
  String get searchTransactionsHint => 'लेन-देन खोजें...';

  @override
  String get applySearchTooltip => 'खोज लागू करें';

  @override
  String get selectRange => 'रेंज चुनें';

  @override
  String get advancedFiltersTitle => 'फ़िल्टर';

  @override
  String get clearAll => 'सभी साफ़ करें';

  @override
  String get dateRangeLabel => 'तारीख सीमा';

  @override
  String get selectDateRange => 'तारीख सीमा चुनें';

  @override
  String get transactionNameLabel => 'लेन-देन का नाम';

  @override
  String get searchViaName => 'नाम से खोजें।';

  @override
  String get typeFilterLabel => 'प्रकार';

  @override
  String get amountRangeLabel => 'राशि सीमा';

  @override
  String get minLabel => 'न्यूनतम';

  @override
  String get maxLabel => 'अधिकतम';

  @override
  String get errorLoadingAccounts => 'खाते लोड करने में त्रुटि';

  @override
  String get categoriesLabel => 'श्रेणियाँ';

  @override
  String get errorLoadingCategories => 'श्रेणियाँ लोड करने में त्रुटि';

  @override
  String get errorLoadingTags => 'टैग लोड करने में त्रुटि';

  @override
  String get applyFilters => 'फ़िल्टर लागू करें';

  @override
  String get creditShort => 'क्रेडिट';

  @override
  String get bucketDawn => 'भोर';

  @override
  String get bucketMorning => 'सुबह';

  @override
  String get bucketNoon => 'दोपहर';

  @override
  String get bucketEvening => 'शाम';

  @override
  String get bucketNight => 'रात';

  @override
  String get weekLabel => 'सप्ताह';

  @override
  String get analyticsTitle => 'खर्च\nविश्लेषण';

  @override
  String get analyticsDescription => 'अपने खर्च के पैटर्न देखें';

  @override
  String get noData => 'कोई डेटा नहीं';

  @override
  String get noTransactionsForPeriod => 'इस अवधि के लिए कोई लेन-देन नहीं मिला';

  @override
  String get biggestTransactions => 'सबसे बड़े लेन-देन';

  @override
  String get spendingTrend => 'खर्च का रुझान';

  @override
  String get activeSelection => 'सक्रिय चयन';

  @override
  String get quickFilters => 'त्वरित फ़िल्टर';

  @override
  String get jumpTo => 'यहाँ जाएँ';

  @override
  String get invalidFormat => 'अमान्य प्रारूप';

  @override
  String get startBeforeEnd => 'आरंभ तिथि अंत से पहले होनी चाहिए';

  @override
  String get futureDatesNotAllowed => 'भविष्य की तिथियाँ अनुमत नहीं हैं';

  @override
  String get manualDateRange => 'मैनुअल तारीख सीमा';

  @override
  String get manualDateRangeDesc =>
      'अपने वित्तीय विश्लेषण के लिए एक कस्टम अवधि निर्दिष्ट करें।';

  @override
  String get fromDateLabel => 'आरंभ तिथि (DD/MM/YYYY)';

  @override
  String get toDateLabel => 'अंत तिथि (DD/MM/YYYY)';

  @override
  String get doneUpper => 'हो गया';

  @override
  String get cancelUpper => 'रद्द करें';

  @override
  String get thresholdSettings => 'सीमा सेटिंग्स';

  @override
  String get resetToDefaults => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get thresholdSmallDesc =>
      'वह राशि जिससे कम लेन-देन छोटे के रूप में चिह्नित होते हैं।';

  @override
  String get thresholdLargeDesc =>
      'वह राशि जिससे अधिक लेन-देन बड़े के रूप में चिह्नित होते हैं।';

  @override
  String get previewLogic => 'पूर्वावलोकन तर्क';

  @override
  String get sizeSmall => 'छोटा';

  @override
  String get sizeMedium => 'मध्यम';

  @override
  String get sizeLarge => 'बड़ा';

  @override
  String get budgetVsActual => 'बजट बनाम वास्तविक';

  @override
  String get errorLoadingBudgets => 'बजट लोड करने में त्रुटि';

  @override
  String get noActiveBudgets => 'कोई सक्रिय बजट नहीं';

  @override
  String get tagWiseAnalytics => 'टैग-वार विश्लेषण';

  @override
  String get spendingByTag => 'टैग के अनुसार खर्च';

  @override
  String get topTagsContribution => 'शीर्ष टैग योगदान';

  @override
  String get noTagsInRange =>
      'आपकी चयनित तारीख सीमा में कोई टैग-संबंधित लेन-देन नहीं है';

  @override
  String get spendingDistribution => 'खर्च वितरण';

  @override
  String get groupLabel => 'समूह';

  @override
  String get errorLoadingData => 'डेटा लोड करने में त्रुटि';

  @override
  String get noDataAvailable => 'कोई डेटा उपलब्ध नहीं';

  @override
  String get transactionSizeDistribution => 'लेन-देन आकार वितरण';

  @override
  String get frequencyByTicketSize => 'टिकट आकार के अनुसार आवृत्ति';

  @override
  String get avgWeeklyHeatmap => 'औसत साप्ताहिक हीटमैप';

  @override
  String get basedOnSelectedFilter => 'आपके चयनित फ़िल्टर के आधार पर';

  @override
  String get intensity => 'तीव्रता';

  @override
  String get applyFilter => 'फ़िल्टर लागू करें';

  @override
  String get thresholdFloorHeading => 'छोटा/मध्यम सीमा (न्यूनतम)';

  @override
  String get thresholdCeilingHeading => 'मध्यम/बड़ा सीमा (अधिकतम)';

  @override
  String get manageAccounts => 'खाते\nप्रबंधित करें';

  @override
  String get addAccount => 'खाता जोड़ें';

  @override
  String get editAccount => 'खाता संपादित करें';

  @override
  String get addFirstAccount =>
      'ट्रैकिंग शुरू करने के लिए अपना पहला खाता जोड़ें';

  @override
  String get addAnotherAccount => 'एक और खाता जोड़ें';

  @override
  String get availableBalance => 'उपलब्ध शेष';

  @override
  String get limitUpper => 'सीमा';

  @override
  String get defaultUpper => 'डिफ़ॉल्ट';

  @override
  String get addTransactionTooltip => 'लेन-देन जोड़ें';

  @override
  String get savingsAccount => 'बचत खाता';

  @override
  String get viewTransactions => 'लेन-देन देखें';

  @override
  String get errorLoadingBalance => 'शेष लोड करने में त्रुटि';

  @override
  String get editLimitSpent => 'खर्च की गई सीमा संपादित करें';

  @override
  String get editBalance => 'शेष संपादित करें';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get removeDefault => 'डिफ़ॉल्ट हटाएं';

  @override
  String get setAsDefaultLabel => 'डिफ़ॉल्ट के रूप में सेट करें';

  @override
  String get currentAvailableBalance => 'वर्तमान उपलब्ध शेष';

  @override
  String get limitSpent => 'खर्च की गई सीमा';

  @override
  String get totalLimit => 'कुल सीमा';

  @override
  String get cannotDeleteAccount => 'खाता हटाया नहीं जा सकता';

  @override
  String get cannotDeleteAccountBody =>
      'इस खाते से लेन-देन जुड़े हैं। इस खाते को हटाने के लिए, पहले जुड़े लेन-देन हटाएं।';

  @override
  String get okLabel => 'ठीक है';

  @override
  String get deleteAccountConfirm => 'खाता हटाएं?';

  @override
  String get limitSpentUpdated => 'खर्च की गई सीमा सफलतापूर्वक अपडेट की गई';

  @override
  String get balanceUpdated => 'शेष सफलतापूर्वक अपडेट किया गया';

  @override
  String get currentLimitSpent => 'वर्तमान खर्च की गई सीमा';

  @override
  String get currentBalance => 'वर्तमान शेष';

  @override
  String get newLimitSpent => 'नई खर्च की गई सीमा';

  @override
  String get newBalance => 'नया शेष';

  @override
  String get enterAccountName => 'कृपया खाता नाम दर्ज करें';

  @override
  String get identity => 'पहचान';

  @override
  String get creditCardName => 'क्रेडिट कार्ड का नाम';

  @override
  String get cashName => 'नकद का नाम';

  @override
  String get bankName => 'बैंक का नाम';

  @override
  String get iconLabel => 'आइकन';

  @override
  String get colorLabel => 'रंग';

  @override
  String get typeLabel => 'प्रकार';

  @override
  String get last4DigitsHint => 'अंतिम 4 अंक (वैकल्पिक)';

  @override
  String get balanceLabel => 'शेष';

  @override
  String get initialBalance => 'प्रारंभिक शेष';

  @override
  String get limitSpentField => 'खर्च की गई सीमा';

  @override
  String get totalLimitField => 'कुल सीमा';

  @override
  String get saveAccount => 'खाता सहेजें';

  @override
  String get totalNetWorth => 'कुल निवल मूल्य';

  @override
  String get assets => 'संपत्ति';

  @override
  String get debt => 'कर्ज';

  @override
  String get cardLast4Note =>
      'कार्ड के अंतिम 4 अंक · कहीं भी साझा नहीं किए जाते';

  @override
  String lastTransaction(String time) {
    return 'अंतिम लेन-देन $time';
  }

  @override
  String deleteAccountBody(String name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं? इस क्रिया को पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get adjustmentNote =>
      'समायोजन एक लेन-देन के रूप में दर्ज किया जाएगा (विश्लेषण प्रभावित नहीं होगा)';

  @override
  String get trackBudgets => 'बजट\nट्रैक करें';

  @override
  String get createBudget => 'बजट बनाएं';

  @override
  String get editBudget => 'बजट संपादित करें';

  @override
  String get noBudgetsYet => 'अभी तक कोई बजट नहीं';

  @override
  String get createBudgetsDesc =>
      'प्रति श्रेणी अपने खर्च को नियंत्रित करने के लिए बजट बनाएं';

  @override
  String get disabledUpper => 'अक्षम';

  @override
  String get expiredUpper => 'समाप्त';

  @override
  String get budgetPeriodEnded => 'बजट अवधि समाप्त';

  @override
  String get budgetPaused => 'बजट वर्तमान में रुका हुआ है';

  @override
  String budgetResetsIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0 में रीसेट होगा';
  }

  @override
  String budgetExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0 में समाप्त होगा';
  }

  @override
  String get progressLabel => 'प्रगति';

  @override
  String get selectCategoryUpper => 'श्रेणी चुनें';

  @override
  String get budgetAmount => 'बजट राशि';

  @override
  String get appliesTo => 'लागू होता है';

  @override
  String get thisMonthOnly => 'केवल\nइस महीने';

  @override
  String get everyMonth => 'हर\nमहीने';

  @override
  String get budgetAlerts => 'बजट अलर्ट';

  @override
  String get addAlert => 'अलर्ट जोड़ें';

  @override
  String get saveBudget => 'बजट सहेजें';

  @override
  String get tapToChangeCategory => 'श्रेणी बदलने के लिए टैप करें';

  @override
  String get chooseCategory => 'श्रेणी चुनें';

  @override
  String get monthlyBudgetPlan => 'मासिक बजट योजना';

  @override
  String get currentSpending => 'वर्तमान खर्च';

  @override
  String get utilization => 'उपयोग';

  @override
  String get budgetDetails => 'बजट विवरण';

  @override
  String get createdOn => 'बनाया गया';

  @override
  String get renewsOn => 'नवीनीकरण';

  @override
  String get expiresOn => 'समाप्ति';

  @override
  String get startedOn => 'शुरू हुआ';

  @override
  String get statusUpper => 'स्थिति';

  @override
  String get activeLabel => 'सक्रिय';

  @override
  String get pausedLabel => 'रुका हुआ';

  @override
  String get activeAlerts => 'सक्रिय अलर्ट';

  @override
  String get noAlertsSet => 'कोई अलर्ट सेट नहीं';

  @override
  String get actionsUpper => 'क्रियाएं';

  @override
  String get pauseLabel => 'रोकें';

  @override
  String get resumeLabel => 'फिर से शुरू करें';

  @override
  String get historyLabel => 'इतिहास';

  @override
  String get deleteBudgetConfirm => 'बजट हटाएं?';

  @override
  String get budgetHistory => 'बजट इतिहास';

  @override
  String get noHistoryYet => 'अभी तक कोई इतिहास नहीं';

  @override
  String get budgetHistoryEmptyDesc =>
      'लेन-देन दर्ज होने के बाद इस बजट का आपका खर्च इतिहास यहाँ दिखाई देगा।';

  @override
  String get overBudget => 'बजट से अधिक';

  @override
  String get underBudget => 'बजट के भीतर';

  @override
  String get enterValidValue => 'एक मान्य मान दर्ज करें';

  @override
  String get amountExceedsBudget => 'राशि बजट सीमा से अधिक नहीं हो सकती';

  @override
  String get alertAlreadyExists => 'इस मान के लिए एक अलर्ट पहले से मौजूद है';

  @override
  String get addAlertTitle => 'अलर्ट जोड़ें';

  @override
  String get selectAlertType => 'अलर्ट प्रकार चुनें';

  @override
  String get percentageType => 'प्रतिशत (%)';

  @override
  String get pushNotification => 'पुश सूचना';

  @override
  String exceededBy(String amount) {
    return '$amount से अधिक';
  }

  @override
  String get budgetAlreadyExists => 'इस श्रेणी के लिए एक बजट पहले से मौजूद है';

  @override
  String deleteBudgetBody(String name) {
    return '\"$name\" के लिए बजट स्थायी रूप से हटा दिया जाएगा।';
  }

  @override
  String alertDesc(String value) {
    return 'जब खर्च मेरे मासिक बजट के $value तक पहुंच जाए तो मुझे सचेत करें।';
  }

  @override
  String get percentageCannotExceed => 'प्रतिशत 100% से अधिक नहीं हो सकता';

  @override
  String alertAmountType(String symbol) {
    return 'निश्चित राशि ($symbol)';
  }

  @override
  String get loansTitle => 'ऋण';

  @override
  String get addLoan => 'ऋण जोड़ें';

  @override
  String get noLoansAdded => 'कोई ऋण नहीं जोड़ा गया';

  @override
  String get loansEmptyDesc =>
      'अपना पहला ऋण ईएमआई ट्रैक करने के लिए + पर टैप करें';

  @override
  String get activeLoans => 'सक्रिय ऋण';

  @override
  String get editLoan => 'ऋण संपादित करें';

  @override
  String get newLoan => 'नया ऋण';

  @override
  String get loanAmount => 'ऋण राशि';

  @override
  String get totalPrincipal => 'कुल मूलधन';

  @override
  String get loanType => 'ऋण प्रकार';

  @override
  String get loanTypeVehicle => 'वाहन';

  @override
  String get loanTypePersonal => 'व्यक्तिगत';

  @override
  String get loanTypeEducation => 'शिक्षा';

  @override
  String get loanTypeOther => 'अन्य';

  @override
  String get loanName => 'ऋण का नाम';

  @override
  String get loanNameHint => 'उदा. Maruti Brezza';

  @override
  String get lenderHint => 'उदा. HDFC Bank';

  @override
  String get referenceNumber => 'संदर्भ संख्या';

  @override
  String get referenceNumberHint => 'स्वीकृति / ऋण आईडी';

  @override
  String get termsLabel => 'शर्तें';

  @override
  String get interestRate => 'ब्याज दर';

  @override
  String get rateFixed => 'निश्चित (Fixed)';

  @override
  String get rateFloating => 'अस्थिर (Floating)';

  @override
  String get payEmi => 'ईएमआई का भुगतान करें';

  @override
  String get payExtra => 'अतिरिक्त भुगतान करें';

  @override
  String get closeLoan => 'ऋण बंद करें';

  @override
  String get progressUpper => 'प्रगति';

  @override
  String get totalUpper => 'कुल';

  @override
  String get paidUpper => 'भुगतान किया गया';

  @override
  String get remainingUpper => 'शेष';

  @override
  String get nextEmiDue => 'अगली ईएमआई देय';

  @override
  String get interestRateUpper => 'ब्याज दर';

  @override
  String get paymentHistory => 'भुगतान का इतिहास';

  @override
  String get noPaymentsRecorded => 'कोई भुगतान रिकॉर्ड नहीं किया गया';

  @override
  String get deleteLoanConfirm => 'ऋण हटाएं?';

  @override
  String get deleteLoanBody =>
      'यह ऋण और सभी जुड़े भुगतान लेनदेन को हटा देगा। इसे वापस नहीं लिया जा सकता।';

  @override
  String get emiPaid => 'ईएमआई का भुगतान किया';

  @override
  String get extraPayment => 'अतिरिक्त भुगतान';

  @override
  String get loanClosure => 'ऋण बंद होना';

  @override
  String get confirmClosure => 'बंद करने की पुष्टि करें';

  @override
  String get confirmPayment => 'भुगतान की पुष्टि करें';

  @override
  String get amountUpper => 'राशि';

  @override
  String get dateUpper => 'दिनांक';

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get totalOutstandingDebt => 'कुल बकाया ऋण';

  @override
  String get paidLabel => 'भुगतान किया गया';

  @override
  String get outstandingTitle => 'बकाया';

  @override
  String get interestLabel => 'ब्याज';

  @override
  String get nextDue => 'अगला देय';

  @override
  String get completedUpper => 'पूरा हुआ';

  @override
  String get lenderField => 'ऋणदाता';

  @override
  String get loanTypeHome => 'गृह ऋण';

  @override
  String get monthlyOutflow => 'मासिक निकासी';

  @override
  String get perMonth => 'प्रति माह';

  @override
  String get tenure => 'अवधि';

  @override
  String get schedule => 'अनुसूची';

  @override
  String get loanStartDate => 'ऋण शुरू होने की तिथि';

  @override
  String get repaymentStart => 'पुनर्भुगतान शुरू';

  @override
  String get firstEmiOn => 'पहली ईएमआई';

  @override
  String get monthlyBillDate => 'मासिक बिल तिथि';

  @override
  String get sourceAccount => 'स्रोत खाता';

  @override
  String get autoAddTransactions => 'लेनदेन स्वचालित रूप से जोड़ें';

  @override
  String get autoAddTransactionsSub =>
      'बिल की तारीख पर \"ऋण ईएमआई\" श्रेणी में प्रत्येक ईएमआई पोस्ट करें';

  @override
  String get notesLabel => 'नोट्स';

  @override
  String get loanNotesHint => 'दस्तावेज़ · स्वीकृति पत्र संदर्भ · कुछ भी';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get confirmAddLoan => 'पुष्टि करें और ऋण जोड़ें';

  @override
  String percentPaid(String pct) {
    return '$pct% भुगतान किया गया';
  }

  @override
  String get navHome => 'होम';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navAnalytics => 'विश्लेषण';

  @override
  String get navMore => 'अधिक';

  @override
  String get speedDialRecurring => 'आवर्ती लेनदेन जोड़ें';

  @override
  String get speedDialLoan => 'ऋण जोड़ें';

  @override
  String get speedDialInvestment => 'निवेश जोड़ें';

  @override
  String get speedDialLendBorrow => 'लेन-देन (उधार) जोड़ें';

  @override
  String get moneyStoriesTitle => 'मनी स्टोरीज़';

  @override
  String get bubbleWelcome => 'स्वागत';

  @override
  String get bubbleDaily => 'दैनिक';

  @override
  String get bubbleWeekly => 'साप्ताहिक';

  @override
  String get bubbleMonthly => 'मासिक';

  @override
  String get bubbleYearly => 'वार्षिक';

  @override
  String get bubbleLoans => 'ऋण';

  @override
  String get bubbleInvestments => 'निवेश';

  @override
  String get bubbleLedger => 'बहीखाता';

  @override
  String get bubbleInsights => 'संकेत';

  @override
  String get storiesArchiveTitle => 'स्टोरीज़ आर्काइव';

  @override
  String get storiesArchiveDesc =>
      'आपके लिए बनाई गई हर रीकैप स्टोरी, सबसे नई पहले।';

  @override
  String get noStoriesYet => 'अभी तक कोई स्टोरी नहीं है';

  @override
  String get keepUsingToSeeRecaps =>
      'अपने रीकैप यहाँ देखने के लिए कुबेर का उपयोग करते रहें।';

  @override
  String get earlierThisWeek => 'इस सप्ताह की शुरुआत में';

  @override
  String get earlierThisMonth => 'इस महीने की शुरुआत में';

  @override
  String get olderLabel => 'पुराने';

  @override
  String get loadingOlderStories => 'पुरानी स्टोरीज़ लोड हो रही हैं';

  @override
  String get justNow => 'अभी-अभी';

  @override
  String minsAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
      one: '1 घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String relativeToday(Object time) {
    return 'आज, $time';
  }

  @override
  String relativeYesterday(Object time) {
    return 'कल, $time';
  }

  @override
  String get utilizedLabel => 'उपयोग किया गया';

  @override
  String utilizedPct(Object pct) {
    return '$pct% उपयोग किया गया';
  }

  @override
  String get editWidgets => 'विजेट संपादित करें';

  @override
  String get editHomeWidgets => 'होम विजेट संपादित करें';

  @override
  String get editHomeWidgetsDesc => 'होम विजेट चुनें और क्रम बदलें';

  @override
  String get editAnalyticsWidgets => 'विश्लेषण विजेट संपादित करें';

  @override
  String get editAnalyticsWidgetsDesc => 'विश्लेषण विजेट चुनें और क्रम बदलें';

  @override
  String get filterAll => '· सभी';

  @override
  String get filterToday => 'आज';

  @override
  String get filterThisWeek => 'इस सप्ताह';

  @override
  String get filterLastWeek => 'पिछले सप्ताह';

  @override
  String get filterThisMonth => 'इस महीने';

  @override
  String get filterLastMonth => 'पिछले महीने';

  @override
  String get filterThisYear => 'इस वर्ष';

  @override
  String get filterCustom => 'कस्टम';

  @override
  String get moreManageTitle => 'प्रबंधन';

  @override
  String get moreToolsTitle => 'सिग्नेचर';

  @override
  String get moreAppTitle => 'ऐप';

  @override
  String get moreTutorialTitle => 'ट्यूटोरियल';

  @override
  String get moreHelpUsTitle => 'हमारी सहायता करें';

  @override
  String get moreAboutTitle => 'के बारे में';

  @override
  String get moreSearchTooltip => 'खोजें';

  @override
  String get moreManageSubtitle => 'अपनी सेटिंग्स, टूल और डेटा प्रबंधित करें';

  @override
  String get menuAccounts => 'खाते';

  @override
  String get menuAccountsDesc => 'आपके वॉलेट और बैंक खाते';

  @override
  String get menuCategories => 'श्रेणियाँ';

  @override
  String get menuCategoriesDesc => 'अपने लेनदेन व्यवस्थित करें';

  @override
  String get menuTags => 'टैग';

  @override
  String get menuTagsDesc => 'लेनदेन के लिए टैग व्यवस्थित करें';

  @override
  String get menuBudgets => 'बजट';

  @override
  String get menuBudgetsDesc => 'मासिक खर्च को ट्रैक और नियंत्रित करें';

  @override
  String get menuRecurring => 'आवर्ती लेनदेन';

  @override
  String get menuRecurringDesc => 'स्वचालित अनुसूचित लेनदेन';

  @override
  String get menuLedger => 'लेन-देन (उधार)';

  @override
  String get menuLedgerDesc => 'दिए या लिए गए पैसे ट्रैक करें';

  @override
  String get menuLoans => 'ऋण (लोन)';

  @override
  String get menuLoansDesc => 'ईएमआई और पुनर्भुगतान की प्रगति ट्रैक करें';

  @override
  String get menuInvestments => 'निवेश';

  @override
  String get menuInvestmentsDesc => 'पोर्टफोलियो मूल्य और वृद्धि ट्रैक करें';

  @override
  String get menuAskKuber => 'कुबेर से पूछें (बीटा)';

  @override
  String get menuAskKuberDesc => 'डिवाइस पर चलने वाला स्मार्ट सहायक';

  @override
  String get menuCalculators => 'कैलकुलेटर और उपकरण';

  @override
  String get menuCalculatorsDesc =>
      'ईएमआई, एसआईपी, वेतन, जीएसटी, स्प्लिट और बहुत कुछ';

  @override
  String get menuSettings => 'सेटिंग्स';

  @override
  String get menuSettingsDesc => 'थीम, मुद्रा और प्रोफ़ाइल';

  @override
  String get menuData => 'डेटा';

  @override
  String get menuDataDesc => 'निर्यात, आयात, स्वचालित बैकअप';

  @override
  String get menuStoriesArchive => 'मनी स्टोरीज़ आर्काइव';

  @override
  String get menuStoriesArchiveDesc => 'हर रीकैप, सबसे नया पहले';

  @override
  String get menuWidgets => 'विजेट';

  @override
  String get menuWidgetsDesc => 'Kuber को सामने रखने के लिए होम स्क्रीन विजेट';

  @override
  String get menuTroubleshoot => 'समस्या निवारण';

  @override
  String get menuTroubleshootDesc => 'डेटा और सुझावों की समस्याओं को ठीक करें';

  @override
  String get menuTutorial => 'ऐप ट्यूटोरियल (बीटा)';

  @override
  String get menuTutorialDesc => 'फीचर वॉकथ्रू को फिर से देखें';

  @override
  String get menuRateUs => 'प्ले स्टोर पर हमें रेट करें';

  @override
  String get menuRateUsDesc => 'कुबेर पसंद आ रहा है? समीक्षा छोड़ें';

  @override
  String get menuShareApp => 'ऐप साझा करें';

  @override
  String get menuShareAppDesc => 'मित्रों और परिवार को कुबेर की सिफारिश करें';

  @override
  String get menuFeedback => 'प्रतिक्रिया सबमिट करें';

  @override
  String get menuFeedbackDesc => 'बग की रिपोर्ट करें या सुविधा का सुझाव दें';

  @override
  String get menuAbout => 'कुबेर के बारे में';

  @override
  String get menuAboutDesc => 'दृष्टिकोण, उत्पत्ति और डेवलपर';

  @override
  String get menuPermissions => 'अनुमतियां';

  @override
  String get menuPermissionsDesc => 'ऐप सीमाएं और सुरक्षा';

  @override
  String get menuDevTools => 'देव टूल्स';

  @override
  String get menuDevToolsDesc => 'केवल डेवलपर्स के लिए उपकरण';

  @override
  String madeInIndia(Object heart) {
    return 'भारत में $heart से निर्मित';
  }

  @override
  String madeInIndiaVersion(Object heart, Object version) {
    return 'भारत में $heart से निर्मित · v$version';
  }

  @override
  String get shareMessage =>
      'अपने खर्चों को प्रबंधित करें जैसा पहले कभी नहीं किया। कुबेर एक बेहद सरल खर्च प्रबंधक है, जिसे भारत में प्यार से बनाया गया है। इसे यहाँ डाउनलोड करें: https://play.google.com/store/apps/details?id=com.grs.kuber';

  @override
  String get menuManageSpaces => '8 स्पेस';

  @override
  String get menuHelpUsHint => 'सहायता के लिए टैप करें';

  @override
  String get menuRateKuber => 'कुबेर को रेट करें';

  @override
  String get menuShare => 'रेफ़र करें';

  @override
  String get menuFeedbackShort => 'प्रतिक्रिया';

  @override
  String get menuAppTutorialShort => 'ऐप ट्यूटोरियल';

  @override
  String get menuNotifications => 'सूचनाएं';

  @override
  String get menuNotificationsDesc => 'हाल के अलर्ट और रिमाइंडर';

  @override
  String get manageCategoriesTitle => 'श्रेणियाँ\nप्रबंधित करें';

  @override
  String get addCategoryGroup => 'श्रेणी/समूह जोड़ें';

  @override
  String get noCategoriesYet => 'अभी तक कोई श्रेणी नहीं है';

  @override
  String get createCategoriesToOrganize =>
      'खर्चों को व्यवस्थित करने के लिए श्रेणियां बनाएं';

  @override
  String get searchCategoriesGroups => 'श्रेणियाँ और समूह खोजें...';

  @override
  String get noMatches => 'कोई मेल नहीं मिला';

  @override
  String noCategoriesGroupsMatch(Object query) {
    return 'कोई श्रेणी या समूह \"$query\" से मेल नहीं खाता।';
  }

  @override
  String get ungroupedLabel => 'बिना समूह के';

  @override
  String get categoryGroupLabel => 'श्रेणी समूह';

  @override
  String get editGroupLabel => 'समूह संपादित करें';

  @override
  String get deleteGroupLabel => 'समूह हटाएं';

  @override
  String get groupAlreadyExists => 'यह समूह पहले से मौजूद है';

  @override
  String get groupNameEmpty => 'समूह का नाम खाली नहीं हो सकता';

  @override
  String get addNewHeader => 'नया जोड़ें';

  @override
  String get addClassifyDesc =>
      'बेहतर ट्रैकिंग के लिए अपने लेनदेन को वर्गीकृत करें';

  @override
  String get addGroupHeader => 'समूह जोड़ें';

  @override
  String get addGroupDesc =>
      'बेहतर स्पष्टता के लिए श्रेणियों को समूहों में व्यवस्थित करें';

  @override
  String get manageTagsTitle => 'टैग\nप्रबंधित करें';

  @override
  String get addTagLabel => 'टैग जोड़ें';

  @override
  String get noTagsYet => 'अभी तक कोई टैग नहीं है';

  @override
  String get createTagsToLabel =>
      'लेनदेन को चिह्नित करने के लिए टैग बनाएं (जैसे #trip, #work)';

  @override
  String get searchTags => 'टैग खोजें...';

  @override
  String noTagsMatch(Object query) {
    return 'कोई टैग \"$query\" से मेल नहीं खाता।';
  }

  @override
  String get editTag => 'टैग संपादित करें';

  @override
  String get deleteTag => 'टैग हटाएं';

  @override
  String get tagNameEmpty => 'टैग का नाम खाली नहीं हो सकता';

  @override
  String get tagAlreadyExists => 'यह टैग पहले से मौजूद है';

  @override
  String get recurringTitle => 'आवर्ती\nलेनदेन';

  @override
  String get recurringDesc => 'अपने नियमित आय और खर्चों को स्वचालित करें';

  @override
  String get addRule => 'नियम जोड़ें';

  @override
  String get noRulesYet => 'अभी तक कोई आवर्ती नियम नहीं है';

  @override
  String get createRulesToAutomate =>
      'किराया, वेतन, एसआईपी आदि स्वचालित करने के लिए नियम बनाएं।';

  @override
  String get activeRules => 'सक्रिय नियम';

  @override
  String get pausedRules => 'ठहरे हुए नियम';

  @override
  String get editRule => 'नियम संपादित करें';

  @override
  String get ruleName => 'नियम का नाम';

  @override
  String get ruleAmount => 'राशि';

  @override
  String get ruleFrequency => 'आवृत्ति';

  @override
  String get nextProcessDate => 'अगली प्रक्रिया तिथि';

  @override
  String get deleteRuleConfirm => 'नियम हटाएं?';

  @override
  String get deleteRuleBody =>
      'यह आवर्ती नियम को हटा देगा। इस नियम द्वारा बनाए गए मौजूदा लेनदेन हटाए नहीं जाएंगे।';

  @override
  String get rulePaused => 'नियम रोक दिया गया';

  @override
  String get ruleResumed => 'नियम फिर से चालू किया गया';

  @override
  String get ledgerTitle => 'उधार (लेन-देन)';

  @override
  String get ledgerDesc => 'दूसरों को दिए गए या उधार लिए गए पैसे ट्रैक करें';

  @override
  String get addEntry => 'प्रविष्टि जोड़ें';

  @override
  String get noLedgerYet => 'अभी तक कोई प्रविष्टि नहीं है';

  @override
  String get createLedgerToTrack =>
      'उधार दिए या लिए गए पैसे ट्रैक करने के लिए + टैप करें';

  @override
  String get whoOwes => 'किसका बकाया है';

  @override
  String get youOweLabel => 'आपकी देनदारी';

  @override
  String get owesYouLabel => 'आपका बकाया';

  @override
  String get settledLabel => 'चुकाया गया';

  @override
  String get settleUp => 'हिसाब बराबर करें';

  @override
  String get deleteEntryConfirm => 'प्रविष्टि हटाएं?';

  @override
  String get deleteEntryBody =>
      'यह इस प्रविष्टि और इसके सभी भुगतानों को हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get investmentsTitle => 'निवेश';

  @override
  String get investmentsDesc =>
      'अपने पोर्टफोलियो मूल्य, योगदान और वृद्धि को ट्रैक करें';

  @override
  String get addInvestment => 'निवेश जोड़ें';

  @override
  String get noInvestmentsYet => 'अभी तक कोई निवेश नहीं है';

  @override
  String get createInvestmentToTrack =>
      'अपने एसआईपी, म्यूचुअल फंड, स्टॉक आदि ट्रैक करने के लिए + टैप करें।';

  @override
  String get portfolioValue => 'पोर्टफोलियो मूल्य';

  @override
  String get totalInvested => 'कुल निवेशित';

  @override
  String get gainLoss => 'लाभ / हानि';

  @override
  String get deleteInvestmentConfirm => 'निवेश हटाएं?';

  @override
  String get deleteInvestmentBody =>
      'यह निवेश रिकॉर्ड और इसके सभी लेनदेन को हटा देगा।';

  @override
  String get troubleshootTitle => 'समस्या निवारण';

  @override
  String get troubleshootDesc =>
      'डेटा विसंगति और सुझाव संबंधी समस्याओं को ठीक करें।';

  @override
  String get rebuildSuggestions => 'सुझाव पुनर्गठित करें';

  @override
  String get rebuildSuggestionsDesc =>
      'आपके इतिहास के आधार पर लेनदेन के स्वतः पूर्ण होने वाले सुझावों को फिर से बनाता है।';

  @override
  String get suggestionsRebuilt => 'सुझाव सफलतापूर्वक पुनर्गठित किए गए';

  @override
  String get cleanOrphans => 'अनाथ डेटा साफ़ करें';

  @override
  String get cleanOrphansDesc =>
      'हटाए गए श्रेणियों या खातों से जुड़े लेनदेन को हटाता है।';

  @override
  String get orphansCleaned => 'अनाथ डेटा साफ़ किया गया';

  @override
  String get clearCache => 'ऐप कैश साफ़ करें';

  @override
  String get clearCacheDesc =>
      'अस्थायी फ़ाइलें साफ़ करता है और आंतरिक डेटाबेस इंडेक्स को फिर से बनाता है।';

  @override
  String get cacheCleared => 'कैश सफलतापूर्वक साफ़ किया गया';

  @override
  String get aboutKuberHeader => 'कुबेर के बारे में';

  @override
  String get aboutKuberDesc =>
      'कुबेर एक सुंदर, सरल, ऑफलाइन-फर्स्ट व्यक्तिगत वित्त ट्रैकर है।';

  @override
  String get privacyPromise => 'गोपनीयता का वादा';

  @override
  String get privacyPromiseDesc =>
      'आपका डेटा कभी भी आपके डिवाइस से बाहर नहीं जाता है। कोई विश्लेषण नहीं, कोई ट्रैकिंग नहीं, कोई क्लाउड सिंक नहीं।';

  @override
  String get openSource => 'ओपन सोर्स';

  @override
  String get openSourceDesc =>
      'ओपन तकनीकों पर निर्मित, पूरी तरह से पारदर्शी और ऑडिट करने योग्य।';

  @override
  String get developerNote => 'डेवलपर की ओर से नोट';

  @override
  String get developerNoteDesc =>
      'कुबेर को व्यक्तिगत वित्त ट्रैकिंग को हल करने के लिए प्यार से बनाया गया है। इसका उपयोग करने के लिए धन्यवाद!';

  @override
  String get permissionsTitle => 'अनुमतियां';

  @override
  String get permissionsDesc => 'ऐप एक्सेस आवश्यकताएं और सुरक्षा सीमाएं।';

  @override
  String get storagePermission => 'स्टोरेज एक्सेस';

  @override
  String get storagePermissionDesc =>
      'संलग्नक छवियों, पीडीएफ को चुनने और आपके डिवाइस पर बैकअप लिखने के लिए आवश्यक।';

  @override
  String get biometricPermission => 'बायोमेट्रिक प्रमाणीकरण';

  @override
  String get biometricPermissionDesc =>
      'वैकल्पिक। फेस आईडी या फिंगरप्रिंट का उपयोग करके कुबेर को सुरक्षित रूप से अनलॉक करने के लिए उपयोग किया जाता है।';

  @override
  String get networkPermission => 'नेटवर्क एक्सेस';

  @override
  String get networkPermissionDesc =>
      'केवल लाइव मुद्रा विनिमय दरों को प्राप्त करने के लिए उपयोग किया जाता है। ऐप 100% ऑफलाइन काम करता है।';

  @override
  String get feedbackTitle => 'प्रतिक्रिया';

  @override
  String get feedbackDesc =>
      'समस्याओं की रिपोर्ट करें, सुविधाओं का सुझाव दें, या नमस्ते कहें!';

  @override
  String get feedbackType => 'प्रतिक्रिया का प्रकार';

  @override
  String get feedbackTypeBug => 'बग रिपोर्ट';

  @override
  String get feedbackTypeFeature => 'सुविधा का सुझाव';

  @override
  String get feedbackTypeOther => 'अन्य';

  @override
  String get feedbackMessage => 'आपका संदेश';

  @override
  String get feedbackMessageHint =>
      'समस्या या अपने सुझाव को विस्तार से बताएं...';

  @override
  String get submitFeedback => 'प्रतिक्रिया सबमिट करें';

  @override
  String get feedbackThankYou => 'आपकी प्रतिक्रिया के लिए धन्यवाद!';

  @override
  String get feedbackMessageRequired => 'कृपया पहले अपना संदेश दर्ज करें';

  @override
  String get dataManagementTitle => 'डेटा प्रबंधन';

  @override
  String get dataManagementDesc =>
      'निर्यात, आयात और अपने डेटा को प्रबंधित करें।';

  @override
  String get exportData => 'डेटा निर्यात करें';

  @override
  String get exportDataDesc =>
      'सभी लेनदेन, खातों और सेटिंग्स को JSON में निर्यात करें।';

  @override
  String get importData => 'डेटा आयात करें';

  @override
  String get importDataDesc =>
      'पहले से निर्यात की गई JSON बैकअप फ़ाइल आयात करें।';

  @override
  String get clearAllData => 'सभी डेटा साफ़ करें';

  @override
  String get clearAllDataDesc =>
      'इस डिवाइस से सभी लेनदेन, खातों और सेटिंग्स को स्थायी रूप से हटा देता है। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get clearDataConfirm => 'सभी डेटा साफ़ करें?';

  @override
  String get clearDataConfirmBody =>
      'यह आपके सभी लेनदेन, खातों, बजट और सेटिंग्स को स्थायी रूप से हटा देगा। यह कार्रवाई अपरिवर्तनीय है। पुष्टि करने के लिए DELETE टाइप करें।';

  @override
  String get backupTitle => 'बैकअप';

  @override
  String get backupDesc => 'मैनुअल बैकअप बनाएं या स्वचालित बैकअप शेड्यूल करें।';

  @override
  String get lentBorrowedTitle => 'दिया और\nलिया';

  @override
  String get noLedgerEntries => 'अभी तक कोई लेज़र एंट्री नहीं';

  @override
  String get ledgerEmptyDesc =>
      'उधार देने या लेने को दर्ज करने के लिए + टैप करें';

  @override
  String get settledUpper => 'चुकता';

  @override
  String get lentLabel => 'उधार दिया';

  @override
  String get borrowedLabel => 'उधार लिया';

  @override
  String get editEntry => 'एंट्री एडिट करें';

  @override
  String get newEntry => 'नई एंट्री';

  @override
  String get amountLent => 'दी गई रकम';

  @override
  String get amountBorrowed => 'ली गई रकम';

  @override
  String get personLabel => 'व्यक्ति';

  @override
  String get whoHint => 'कौन?';

  @override
  String get fromAccountLabel => 'इस खाते से';

  @override
  String get toAccountLabel => 'इस खाते में';

  @override
  String get dateLabel => 'तारीख';

  @override
  String get lentOn => 'इस दिन दिया';

  @override
  String get borrowedOn => 'इस दिन लिया';

  @override
  String get expectedReturn => 'वापसी की उम्मीद';

  @override
  String get ledgerNotesHint => 'संदर्भ, IOU रेफ़रंस, कुछ भी';

  @override
  String get addToLedger => 'लेज़र में जोड़ें';

  @override
  String get accountTitle => 'खाता';

  @override
  String get expectedOn => 'इस दिन तक उम्मीद है';

  @override
  String get lentTransaction => 'दिया गया लेन-देन';

  @override
  String get borrowedTransaction => 'लिया गया लेन-देन';

  @override
  String get addPayment => 'पेमेंट जोड़ें';

  @override
  String get markSettled => 'चुकता मार्क करें';

  @override
  String get repaymentProgress => 'चुकौती की प्रोग्रेस';

  @override
  String get dueDate => 'ड्यू डेट';

  @override
  String get markSettledConfirm => 'क्या चुकता मार्क करें?';

  @override
  String get markSettledBody =>
      'इससे बची हुई रकम को पेमेंट के तौर पर रिकॉर्ड किया जाएगा और इस एंट्री को चुकता मार्क किया जाएगा।';

  @override
  String get settleLabel => 'चुकता करें';

  @override
  String get deleteLedgerConfirm => 'क्या लेज़र एंट्री मिटाएं?';

  @override
  String get deleteLedgerBody =>
      'इससे एंट्री और सभी जुड़े हुए लेन-देन मिट जाएंगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get paymentReceived => 'पेमेंट मिल गई';

  @override
  String get paymentMade => 'पेमेंट कर दी';

  @override
  String get recordPayment => 'पेमेंट दर्ज करें';

  @override
  String get recordPaymentUpper => 'पेमेंट दर्ज करें';

  @override
  String get netPosition => 'नेट पोज़िशन';

  @override
  String get youWillReceive => 'आपको मिलेंगे';

  @override
  String get youOwe => 'आपको देने हैं';

  @override
  String get noDueDate => 'कोई ड्यू डेट नहीं';

  @override
  String get lentUpper => 'उधार दिया';

  @override
  String get borrowedUpper => 'उधार लिया';

  @override
  String ledgerDuplicateWarningLent(String person) {
    return '$person के लिए एक एक्टिव एंट्री (उधार दिया) पहले से मौजूद है। क्या आप सचमुच नई एंट्री बनाना चाहते हैं?';
  }

  @override
  String ledgerDuplicateWarningBorrow(String person) {
    return '$person के लिए एक एक्टिव एंट्री (उधार लिया) पहले से मौजूद है। क्या आप सचमुच नई एंट्री बनाना चाहते हैं?';
  }

  @override
  String get ledgerEvensOut => 'बराबर हो गया';

  @override
  String get ledgerInYourFavour => 'आपके पक्ष में';

  @override
  String get ledgerOwedToOthers => 'दूसरों को देने हैं';

  @override
  String ledgerActiveEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एक्टिव एंट्री',
      one: '1 एक्टिव एंट्री',
    );
    return '$_temp0';
  }

  @override
  String get ledgerNoOne => 'कोई नहीं';

  @override
  String ledgerAcrossPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोगों के बीच',
      one: '1 व्यक्ति के बीच',
    );
    return '$_temp0';
  }

  @override
  String settledOnUpper(String date) {
    return '$date को चुकता';
  }

  @override
  String dueOnUpper(String date) {
    return '$date को ड्यू';
  }

  @override
  String get overdueLower => 'ओवरड्यू';

  @override
  String pctReceived(String pct) {
    return '$pct% मिल गया';
  }

  @override
  String pctPaidBack(String pct) {
    return '$pct% चुका दिया';
  }

  @override
  String amountRemaining(String amount) {
    return '$amount बाकी है';
  }

  @override
  String errorWithDetails(String details) {
    return 'गड़बड़ी: $details';
  }

  @override
  String get notSetTapToAdd => 'सेट नहीं किया गया · जोड़ने के लिए टैप करें';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिनों में',
      one: '1 दिन में',
    );
    return '$_temp0';
  }

  @override
  String createdOnUpper(String date) {
    return '$date को बनाया गया';
  }

  @override
  String get noInvestments => 'कोई निवेश ट्रैक नहीं किया गया';

  @override
  String get investmentsEmptyDesc => 'अपना पहला निवेश जोड़ने के लिए + टैप करें';

  @override
  String get allInvestmentsUpper => 'सभी निवेश';

  @override
  String get invTypeSip => 'SIP';

  @override
  String get invTypeMutualFund => 'म्यूचुअल फंड';

  @override
  String get invTypeStocks => 'स्टॉक';

  @override
  String get invTypeGold => 'सोना';

  @override
  String get invTypeFd => 'FD';

  @override
  String get invTypeRd => 'RD';

  @override
  String get invTypeCrypto => 'क्रिप्टो';

  @override
  String get invTypeTrading => 'ट्रेडिंग';

  @override
  String get invTypeRealEstate => 'रियल एस्टेट';

  @override
  String get invTypeEtf => 'ETF';

  @override
  String get invTypeBonds => 'बॉन्ड';

  @override
  String get invTypeCollectible => 'संग्रहणीय';

  @override
  String get invTypeOther => 'अन्य';

  @override
  String get editInvestment => 'निवेश एडिट करें';

  @override
  String get newInvestment => 'नया निवेश';

  @override
  String get investmentName => 'निवेश का नाम';

  @override
  String get valueLabel => 'वैल्यू';

  @override
  String get totalInvestedInclNew => 'कुल निवेश (नए योगदान सहित)';

  @override
  String get investedAmountInitial => 'निवेश की गई रकम (शुरुआती)';

  @override
  String get autoDebitSip => 'ऑटो-डेबिट SIP';

  @override
  String get enableAutoDebitSip => 'ऑटो-डेबिट SIP चालू करें';

  @override
  String get automateMonthlyContrib => 'अपने मासिक योगदान को ऑटोमेट करें';

  @override
  String get monthlySipAmount => 'मासिक SIP रकम';

  @override
  String get sipDate => 'SIP की तारीख';

  @override
  String get debitedFrom => 'इस खाते से कटेंगे';

  @override
  String get optionalContext => 'वैकल्पिक संदर्भ';

  @override
  String get addContribution => 'योगदान जोड़ें';

  @override
  String get updateValue => 'वैल्यू अपडेट करें';

  @override
  String get investedUpper => 'निवेश किया गया';

  @override
  String get currentUpper => 'मौजूदा';

  @override
  String get gainLossUpper => 'फ़ायदा/नुकसान';

  @override
  String get sipConfiguration => 'SIP कॉन्फ़िगरेशन';

  @override
  String get monthlySip => 'मासिक SIP';

  @override
  String get strategyNotes => 'रणनीति के नोट्स';

  @override
  String get contributionHistory => 'योगदान की हिस्ट्री';

  @override
  String get noContributions => 'कोई योगदान दर्ज नहीं है';

  @override
  String get updateCurrentValue => 'मौजूदा वैल्यू अपडेट करें';

  @override
  String get updateLabel => 'अपडेट करें';

  @override
  String get contributionLabel => 'योगदान';

  @override
  String get recordContributionUpper => 'योगदान दर्ज करें';

  @override
  String get noteOptionalUpper => 'नोट (वैकल्पिक)';

  @override
  String get assetAllocation => 'एसेट एलोकेशन';

  @override
  String get investmentNameHint => 'जैसे, Nifty 50 Index Fund';

  @override
  String sipAmountPrefix(String amount) {
    return 'SIP $amount';
  }

  @override
  String monthlySipValue(String amount, String day) {
    return '$day तारीख को $amount';
  }

  @override
  String get addRecurring => 'आवर्ती (रिकरिंग) जोड़ें';

  @override
  String get noRecurring => 'कोई रिकरिंग लेन-देन नहीं';

  @override
  String get recurringEmptyDesc =>
      'सब्सक्रिप्शन और बार-बार होने वाले पेमेंट ऑटोमेट करें';

  @override
  String get rulesUpper => 'नियम';

  @override
  String get recentlyProcessed => 'हाल ही में प्रोसेस किए गए';

  @override
  String get freqDaily => 'रोज़';

  @override
  String get freqWeekly => 'हर हफ़्ते';

  @override
  String get freqBiweekly => 'हर दो हफ़्ते में';

  @override
  String get freqMonthly => 'हर महीने';

  @override
  String get freqQuarterly => 'हर तिमाही';

  @override
  String get freqYearly => 'हर साल';

  @override
  String get freqCustom => 'कस्टम';

  @override
  String get editRecurring => 'रिकरिंग एडिट करें';

  @override
  String get newRecurring => 'नया रिकरिंग';

  @override
  String get transactionLabel => 'लेन-देन';

  @override
  String get amountTitle => 'रकम';

  @override
  String get recurringNameHint => 'नाम (जैसे Netflix, किराया)';

  @override
  String get whereLabel => 'कहाँ';

  @override
  String get scheduleSublabel => 'यह लेन-देन कब दोहराया जाएगा';

  @override
  String get frequencyLabel => 'फ़्रीक्वेंसी';

  @override
  String get everyLabel => 'हर';

  @override
  String get daysLabel => 'दिन';

  @override
  String get startsOn => 'इस दिन से शुरू';

  @override
  String get startDate => 'शुरू होने की तारीख';

  @override
  String get endsLabel => 'खत्म होता है';

  @override
  String get neverLabel => 'कभी नहीं';

  @override
  String get afterN => 'N के बाद';

  @override
  String get onDate => 'इस तारीख को';

  @override
  String get afterLabel => 'के बाद';

  @override
  String get occurrencesLabel => 'बार';

  @override
  String get endDate => 'खत्म होने की तारीख';

  @override
  String get recurringNotesHint => 'वैकल्पिक · संदर्भ, रेफ़रंस, कुछ भी';

  @override
  String get saveRecurring => 'रिकरिंग सेव करें';

  @override
  String get nextOccurrenceLabel => 'अगली बार';

  @override
  String get cadenceDaily => 'फिर हर दिन';

  @override
  String get cadenceWeekly => 'फिर हर हफ़्ते';

  @override
  String get cadenceBiweekly => 'फिर हर 2 हफ़्ते में';

  @override
  String get cadenceMonthly => 'फिर हर महीने';

  @override
  String get cadenceYearly => 'फिर हर साल';

  @override
  String get cadenceCustom => 'फिर हर कस्टम अंतराल पर';

  @override
  String get activeUpper => 'चालू';

  @override
  String get activeCustomUpper => 'चालू • कस्टम';

  @override
  String get pausedUpper => 'रोका गया';

  @override
  String freqEveryNDays(String count) {
    return 'हर $count दिन';
  }

  @override
  String recurringAmountLabel(String type) {
    return 'रिकरिंग $type की रकम';
  }

  @override
  String get frequencyUpper => 'फ़्रीक्वेंसी';

  @override
  String get deleteAutomationConfirm => 'क्या ऑटोमेशन मिटाएं?';

  @override
  String deleteAutomationBody(String name) {
    return '\"$name\" का रिकरिंग नियम हमेशा के लिए मिटा दिया जाएगा।';
  }

  @override
  String get monthlyAutomationCost => 'मासिक ऑटोमेशन की लागत';

  @override
  String get upcomingCharges => 'आने वाले खर्चे';

  @override
  String get todayUpper => 'आज';

  @override
  String get tomorrowUpper => 'कल';

  @override
  String get yesterdayUpper => 'बीता हुआ कल';

  @override
  String inDaysUpper(String count) {
    return '$count दिनों में';
  }

  @override
  String get nextChargeLabel => 'अगला खर्च';

  @override
  String get backingUpAuto => 'अपने-आप बैकअप हो रहा है';

  @override
  String get processingRecurring => 'रिकरिंग प्रोसेस हो रहा है';

  @override
  String get savingCopyToFolder =>
      'आपके चुने गए फ़ोल्डर में एक कॉपी सेव की जा रही है।';

  @override
  String get creatingMissedTxns => 'छूटे हुए लेन-देन बनाए जा रहे हैं।';

  @override
  String get folderUpper => 'फ़ोल्डर';

  @override
  String get processedUpper => 'प्रोसेस हो गया';

  @override
  String get selectedLabel => 'चुना गया';

  @override
  String nTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेन-देन',
      one: '1 लेन-देन',
    );
    return '$_temp0';
  }

  @override
  String get networkUpper => 'नेटवर्क';

  @override
  String get localOnly => 'सिर्फ़ लोकल';

  @override
  String get transactionHistory => 'लेन-देन की हिस्ट्री';

  @override
  String errorLoadingHistory(String details) {
    return 'हिस्ट्री लोड करने में गड़बड़ी: $details';
  }

  @override
  String get recurringHistoryEmptyDesc =>
      'इस ऑटोमेशन से जनरेट किए गए लेन-देन यहाँ दिखेंगे।';

  @override
  String get todayLower => 'आज';

  @override
  String get tomorrowLower => 'कल';

  @override
  String get betaBadge => 'बीटा';

  @override
  String get noCategories => 'अभी तक कोई श्रेणी नहीं';

  @override
  String get categoriesEmptyDesc =>
      'अपने खर्चों को व्यवस्थित करने के लिए श्रेणियां बनाएं';

  @override
  String get addCategory => 'श्रेणी जोड़ें';

  @override
  String get searchCategoriesHint => 'श्रेणियां और समूह खोजें...';

  @override
  String get addNew => 'नया जोड़ें';

  @override
  String get addCategoryDesc =>
      'बेहतर ट्रैकिंग के लिए अपने लेन-देन को वर्गीकृत करें';

  @override
  String get addGroup => 'समूह जोड़ें';

  @override
  String get editGroup => 'समूह संपादित करें';

  @override
  String get categoryGroupSubtitle => 'श्रेणी समूह';

  @override
  String get groupNameHint => 'समूह का नाम (जैसे भोजन, परिवहन)';

  @override
  String get deleteGroupConfirm => 'समूह हटाएं?';

  @override
  String deleteGroupBody(String name) {
    return '\"$name\" की श्रेणियां \"अवर्गीकृत\" में ले जाई जाएंगी।';
  }

  @override
  String get categoryDetail => 'श्रेणी विवरण';

  @override
  String get groupUpper => 'समूह';

  @override
  String get typeUpper => 'प्रकार';

  @override
  String get incomeAndExpense => 'आय और व्यय';

  @override
  String get cannotDeleteCategory => 'श्रेणी हटा नहीं सकते';

  @override
  String get cannotDeleteCategoryBody =>
      'इस श्रेणी से लेन-देन जुड़े हुए हैं। इस श्रेणी को हटाने के लिए, पहले जुड़े हुए लेन-देन हटाएं।';

  @override
  String get editCategory => 'श्रेणी संपादित करें';

  @override
  String get newCategory => 'नई श्रेणी';

  @override
  String get optionalLabel => 'वैकल्पिक';

  @override
  String get appearance => 'दिखावट';

  @override
  String get bothLabel => 'दोनों';

  @override
  String get saveCategory => 'श्रेणी सहेजें';

  @override
  String get categoryUpdated => 'श्रेणी अपडेट की गई';

  @override
  String get categoryAdded => 'श्रेणी जोड़ी गई';

  @override
  String get categoryNameLabel => 'श्रेणी का नाम';

  @override
  String get livePreview => 'लाइव प्रीव्यू';

  @override
  String get selectGroup => 'समूह चुनें';

  @override
  String get groupNameShortHint => 'समूह का नाम...';

  @override
  String get addNewGroup => 'नया समूह जोड़ें';

  @override
  String get noBudgetSet => 'कोई बजट सेट नहीं है';

  @override
  String get categoriesTitle => 'श्रेणियां\nप्रबंधित करें';

  @override
  String noCategoryMatches(String query) {
    return '\"$query\" से कोई श्रेणी या समूह मेल नहीं खाता।';
  }

  @override
  String get deleteCategoryConfirm => 'श्रेणी हटाएं?';

  @override
  String deleteCategoryBody(String name) {
    return '\"$name\" स्थायी रूप से हटा दिया जाएगा।';
  }

  @override
  String get categoryNameHint => 'जैसे: किराना, किराया, वेतन';

  @override
  String get tagsTitle => 'टैग\nप्रबंधित करें';

  @override
  String get tagsHeaderDesc => 'कस्टम लेबल के साथ लेन-देन व्यवस्थित करें।';

  @override
  String get addTag => 'टैग जोड़ें';

  @override
  String get noTags => 'अभी तक कोई टैग नहीं';

  @override
  String get tagsEmptyDesc =>
      'विशिष्ट खर्चों को ट्रैक करने के लिए हैशटैग बनाएं।';

  @override
  String get disabledLabel => 'अक्षम';

  @override
  String get noTransactions => 'कोई लेन-देन नहीं';

  @override
  String get newTag => 'नया टैग';

  @override
  String get updateTag => 'टैग अपडेट करें';

  @override
  String get createTag => 'टैग बनाएं';

  @override
  String get enableLabel => 'सक्षम करें';

  @override
  String get disableLabel => 'अक्षम करें';

  @override
  String get deleteTagConfirm => 'टैग हटाएं?';

  @override
  String deleteTagBody(String name) {
    return 'टैग \"#$name\" स्थायी रूप से हटा दिया जाएगा।';
  }

  @override
  String get selectTags => 'टैग चुनें';

  @override
  String get tagNameHint => 'उदाहरण: वीकेंड, ट्रिप-टू-गोवा';

  @override
  String get searchOrCreateTagHint => 'खोजें या टैग बनाएं...';

  @override
  String get tagDisabledMessage =>
      'टैग अक्षम है। इसे अधिक → टैग से सक्षम करें।';

  @override
  String get exportHistory => 'इतिहास निर्यात करें';

  @override
  String get exportAnalytics => 'एनालिटिक्स निर्यात करें';

  @override
  String get selectFormat => 'प्रारूप चुनें';

  @override
  String get formatUpper => 'प्रारूप';

  @override
  String get spreadsheetLabel => 'स्प्रेडशीट';

  @override
  String get documentLabel => 'दस्तावेज़';

  @override
  String get pdfDocument => 'PDF दस्तावेज़';

  @override
  String get pdfDocumentDesc => 'उच्च-निष्ठा मुद्रण के लिए यूनिवर्सल प्रारूप।';

  @override
  String get generateReport => 'रिपोर्ट बनाएं';

  @override
  String get applyCurrentFilters => 'वर्तमान फ़िल्टर लागू करें';

  @override
  String get applyFiltersDesc =>
      'इतिहास पृष्ठ से सक्रिय फ़िल्टर का उपयोग करके रिपोर्ट बनाएं।';

  @override
  String get periodAllTime => 'सभी समय';

  @override
  String get selectedPeriod => 'चयनित अवधि';

  @override
  String get analyticsDateFilterInfo =>
      'आपके वर्तमान एनालिटिक्स दृश्य से दिनांक फ़िल्टर इस रिपोर्ट पर स्वचालित रूप से लागू होते हैं।';

  @override
  String get exportSuccessful => 'निर्यात सफल';

  @override
  String get reportReady => 'आपकी रिपोर्ट तैयार है।';

  @override
  String get openFile => 'फ़ाइल खोलें';

  @override
  String get savingEllipsis => 'सहेजा जा रहा है...';

  @override
  String get saveToFolder => 'फ़ोल्डर में सहेजें';

  @override
  String get shareLabel => 'साझा करें';

  @override
  String get noAppToOpen => 'इस फ़ाइल प्रकार को खोलने के लिए कोई ऐप नहीं मिला।';

  @override
  String get fileSaved => 'फ़ाइल सफलतापूर्वक सहेजी गई।';

  @override
  String couldNotShareFile(String details) {
    return 'फ़ाइल साझा नहीं की जा सकी: $details';
  }

  @override
  String get exportFailed => 'निर्यात विफल';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get exportGenerateFailed =>
      'फ़ाइल बनाने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get failedToSaveFile => 'फ़ाइल सहेजने में विफल।';

  @override
  String get chartsTitle => 'चार्ट';

  @override
  String get chartsSubtitle => 'समय के साथ अपने खर्च के पैटर्न की कल्पना करें।';

  @override
  String get wipBadge => 'WIP';

  @override
  String get failedToLoadData => 'डेटा लोड करने में विफल';

  @override
  String get noDataForPeriod => 'इस अवधि के लिए कोई डेटा नहीं';

  @override
  String get tapBarForDetails => 'विवरण देखने के लिए बार पर टैप करें';

  @override
  String get incomeUpper => 'आय';

  @override
  String get expenseUpper => 'व्यय';

  @override
  String get netUpper => 'शुद्ध';

  @override
  String get noExpenseBreakdown => 'कोई व्यय विवरण उपलब्ध नहीं है।';

  @override
  String get byCategoryUpper => 'श्रेणी के अनुसार';

  @override
  String get faqTitle => 'अक्सर पूछे जाने वाले प्रश्न';

  @override
  String get faqAddTxnQ => 'मैं लेन-देन कैसे जोड़ूं?';

  @override
  String get faqAddTxnA =>
      'नया लेन-देन जोड़ने के लिए नीचे दाईं ओर + बटन पर टैप करें। राशि भरें, एक श्रेणी और खाता चुनें, फिर सहेजें।';

  @override
  String get faqAccountsQ => 'मैं खाते कैसे प्रबंधित करूं?';

  @override
  String get faqAccountsA =>
      'अपने सभी वॉलेट और बैंक खाते देखने के लिए अधिक → खाते पर जाएं। आप वहां से नए खाते जोड़ सकते हैं या मौजूदा खातों को संपादित कर सकते हैं।';

  @override
  String get faqTransfersQ => 'स्थानांतरण कैसे काम करते हैं?';

  @override
  String get faqTransfersA =>
      'लेन-देन जोड़ते समय, प्रकार के रूप में \"स्थानांतरण\" चुनें। स्रोत और गंतव्य खाते चुनें और राशि उनके बीच स्थानांतरित हो जाएगी।';

  @override
  String get faqCategoriesQ => 'क्या मैं श्रेणियों को अनुकूलित कर सकता हूं?';

  @override
  String get faqCategoriesA =>
      'हाँ! सभी श्रेणियां देखने के लिए अधिक → श्रेणियां पर जाएं। डिफ़ॉल्ट श्रेणियां हटाई नहीं जा सकतीं, लेकिन आप अपनी स्वयं की कस्टम श्रेणियां जोड़ सकते हैं।';

  @override
  String get dataExportTitle => 'डेटा निर्यात करें';

  @override
  String get backupUpper => 'बैकअप';

  @override
  String get exportCsvDesc =>
      'लेन-देन, श्रेणियां, खाते और टैग निर्यात करता है। इसमें आवर्ती स्वचालन, बजट, ऋण, निवेश या अटैचमेंट शामिल नहीं हैं।';

  @override
  String get exportJsonDesc =>
      'संपूर्ण ऐप बैकअप (अटैचमेंट को छोड़कर)। इसका उपयोग नए डिवाइस पर या पुनर्स्थापना के बाद आपके सभी डेटा को पुनर्स्थापित करने के लिए किया जा सकता है।';

  @override
  String get fileReady => 'आपकी फ़ाइल तैयार है।';

  @override
  String get saveACopy => 'एक प्रति सहेजें';

  @override
  String get dataImportTitle => 'डेटा आयात करें';

  @override
  String get selectFileImport => 'फ़ाइल चुनें और आयात करें';

  @override
  String get overrideExistingData => 'मौजूदा डेटा को ओवरराइड करें';

  @override
  String get importWipeDesc =>
      'आयात करने से पहले सभी मौजूदा डेटा मिटा दिए जाएंगे।';

  @override
  String get importMergeDesc =>
      'नए रिकॉर्ड मौजूदा डेटा के साथ मिला दिए जाएंगे।';

  @override
  String get importWipeWarning =>
      'आयात करने से पहले सभी मौजूदा डेटा स्थायी रूप से हटा दिए जाएंगे।';

  @override
  String get importMergeChip =>
      'नए रिकॉर्ड आपके मौजूदा डेटा के साथ मिला दिए जाएंगे।';

  @override
  String get importReplaceWarning =>
      'सभी मौजूदा डेटा स्थायी रूप से हटा दिए जाएंगे और बैकअप से बदल दिए जाएंगे।';

  @override
  String get downloadTemplate => 'टेम्प्लेट डाउनलोड करें';

  @override
  String get downloadTemplateDesc =>
      'अपने डेटा को प्रारूपित करने के लिए सही कॉलम हेडर वाला एक CSV प्राप्त करें।';

  @override
  String get backupsTitle => 'स्वचालित\nबैकअप';

  @override
  String get backupsSubtitle =>
      'एक शेड्यूल पर, अपने डिवाइस में सहेजे गए डेटा की एक ताज़ा प्रति रखें।';

  @override
  String get statusSectionLabel => 'स्थिति';

  @override
  String get configurationLabel => 'कॉन्फ़िगरेशन';

  @override
  String get actionsLabel => 'क्रियाएं';

  @override
  String get backupNow => 'अभी बैकअप लें';

  @override
  String get alreadyBackedUpToday => 'आज पहले ही बैकअप लिया जा चुका है';

  @override
  String get lastBackupFailed => 'पिछला बैकअप विफल रहा';

  @override
  String get backupFolderErrorDesc =>
      'हम आपके बैकअप फ़ोल्डर तक नहीं पहुंच सके। हो सकता है कि इसे स्थानांतरित कर दिया गया हो या अनुमति रद्द कर दी गई हो।';

  @override
  String attemptedOn(String label) {
    return '$label को प्रयास किया गया';
  }

  @override
  String get chooseNewFolder => 'नया फ़ोल्डर चुनें';

  @override
  String get backedUp => 'बैकअप लिया गया';

  @override
  String backedUpOn(String label) {
    return '$label को बैकअप लिया गया';
  }

  @override
  String lastCopySaved(String count) {
    return 'अंतिम प्रति सफलतापूर्वक सहेजी गई। आपके सबसे हाल के $count बैकअप रखे जा रहे हैं।';
  }

  @override
  String get neverLoseData => 'अपना डेटा कभी न खोएं';

  @override
  String get neverLoseDataDesc =>
      'स्वचालित बैकअप चालू करें और Kuber आपके द्वारा चुने गए फ़ोल्डर में एक प्रति सहेजेगा।';

  @override
  String get automaticBackups => 'स्वचालित बैकअप';

  @override
  String get saveCopyOnSchedule => 'शेड्यूल पर एक प्रति सहेजें';

  @override
  String get keepLast => 'अंतिम रखें';

  @override
  String get backupFolder => 'बैकअप फ़ोल्डर';

  @override
  String get exportingData => 'डेटा निर्यात किया जा रहा है...';

  @override
  String get preparingFile => 'आपकी फ़ाइल तैयार की जा रही है';

  @override
  String get dataExportedSuccess => 'डेटा सफलतापूर्वक निर्यात किया गया';

  @override
  String get exportComplete => 'निर्यात पूर्ण';

  @override
  String savedToDownloads(String fileName) {
    return 'Downloads/$fileName में सहेजा गया';
  }

  @override
  String exportFailedMsg(String error) {
    return 'निर्यात विफल: $error';
  }

  @override
  String get downloadingTemplate => 'टेम्प्लेट डाउनलोड किया जा रहा है...';

  @override
  String get preparingCsvTemplate => 'CSV टेम्प्लेट तैयार किया जा रहा है';

  @override
  String get templateDownloadedSuccess =>
      'टेम्प्लेट सफलतापूर्वक डाउनलोड किया गया';

  @override
  String get downloadComplete => 'डाउनलोड पूर्ण';

  @override
  String downloadFailedMsg(String error) {
    return 'डाउनलोड विफल: $error';
  }

  @override
  String get downloadFailedTitle => 'डाउनलोड विफल';

  @override
  String importFailedMsg(String error) {
    return 'आयात विफल: $error';
  }

  @override
  String get mockDataGenerated => 'मॉक डेटा सफलतापूर्वक बनाया गया';

  @override
  String generationFailedMsg(String error) {
    return 'निर्माण विफल: $error';
  }

  @override
  String get allDataCleared => 'सभी डेटा सफलतापूर्वक साफ़ किए गए';

  @override
  String clearFailedMsg(String error) {
    return 'साफ़ करना विफल: $error';
  }

  @override
  String rebuildFailedMsg(String error) {
    return 'पुनर्निर्माण विफल: $error';
  }

  @override
  String notifNewRecurring(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आवर्ती लेन-देन जोड़े गए',
      one: 'नया आवर्ती लेन-देन',
    );
    return '$_temp0';
  }

  @override
  String notifRecurringBody(String name) {
    return '$name - जब आप दूर थे तब जोड़ा गया';
  }

  @override
  String get notifLoanEmiTitle => 'लोन EMI कट गई';

  @override
  String notifLoanEmiBody(String name) {
    return '$name - आपके लेन-देन में EMI जोड़ी गई';
  }

  @override
  String get notifInvestmentTitle => 'निवेश योगदान जोड़ा गया';

  @override
  String notifInvestmentBody(String name) {
    return '$name - SIP योगदान दर्ज किया गया';
  }

  @override
  String get notifMoneyToCollect => 'पैसे लेने हैं';

  @override
  String get notifMoneyToRepay => 'पैसे देने हैं';

  @override
  String notifLedgerReminderBody(String person, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$person - $count दिनों से बकाया है',
      one: '$person - 1 दिन से बकाया है',
      zero: '$person - आज देय है',
    );
    return '$_temp0';
  }

  @override
  String get notifBudgetAlertTitle => 'बजट अलर्ट';

  @override
  String notifBudgetReachedBody(String pct, String category) {
    return 'आप अपने $category बजट के $pct% तक पहुंच गए हैं';
  }

  @override
  String notifBudgetSpentBody(String amount, String category) {
    return 'आपने $category श्रेणी में $amount खर्च किए हैं';
  }

  @override
  String get wgtBalanceHeroName => 'बैलेंस कार्ड';

  @override
  String get wgtBalanceHeroDesc =>
      'आय / व्यय विभाजन के साथ वर्तमान महीने का नेट';

  @override
  String get wgtInsightStoriesName => 'मनी स्टोरीज़';

  @override
  String get wgtInsightStoriesDesc =>
      'आपके पैसों के बारे में रीकैप और हाइलाइट्स';

  @override
  String get wgtQuickAddName => 'क्विक ऐड';

  @override
  String get wgtQuickAddDesc => 'वन-टैप खर्च / आय / ट्रांसफर एंट्री';

  @override
  String get wgtSpendingStatsName => 'खर्च के आंकड़े';

  @override
  String get wgtSpendingStatsDesc => 'इस महीने खर्च बनाम प्राप्त राशि';

  @override
  String get wgtHomeAccountsName => 'बैंक खाते';

  @override
  String get wgtHomeAccountsDesc => 'सभी खाते और बैलेंस';

  @override
  String get wgtSevenDayChartName => 'पिछले 7 दिनों का चार्ट';

  @override
  String get wgtSevenDayChartDesc => 'पिछले सप्ताह की दैनिक आय बनाम खर्च';

  @override
  String get wgtBudgetSnapshotName => 'बजट स्नैपशॉट';

  @override
  String get wgtBudgetSnapshotDesc => 'सक्रिय बजट के विरुद्ध प्रगति';

  @override
  String get wgtUpcomingRecurringName => 'आगामी आवर्ती लेन-देन';

  @override
  String get wgtUpcomingRecurringDesc => 'अगले देय आवर्ती लेन-देन';

  @override
  String get wgtRecentTransactionsName => 'हाल के लेन-देन';

  @override
  String get wgtRecentTransactionsDesc => 'नवीनतम गतिविधि एक नज़र में';

  @override
  String get wgtSummaryCardName => 'समरी कार्ड';

  @override
  String get wgtSummaryCardDesc => 'इस अवधि के लिए आय, व्यय और नेट';

  @override
  String get wgtSpendingTrendName => 'खर्च का ट्रेंड';

  @override
  String get wgtSpendingTrendDesc => 'बकेट ड्रॉपडाउन के साथ बार / लाइन चार्ट';

  @override
  String get wgtWeeklyHeatmapName => 'साप्ताहिक हीटमैप';

  @override
  String get wgtWeeklyHeatmapDesc => 'सप्ताह के दिन के अनुसार औसत खर्च';

  @override
  String get wgtSizeDistributionName => 'लेन-देन का आकार';

  @override
  String get wgtSizeDistributionDesc => 'छोटा / मध्यम / बड़ा ब्रेकडाउन';

  @override
  String get wgtCategoryBreakdownName => 'श्रेणी के अनुसार ब्रेकडाउन';

  @override
  String get wgtCategoryBreakdownDesc => 'श्रेणी के अनुसार समूहीकृत खर्च';

  @override
  String get wgtTagAnalyticsName => 'टैग एनालिटिक्स';

  @override
  String get wgtTagAnalyticsDesc => 'टैग द्वारा समूहीकृत कुल';

  @override
  String get wgtBiggestTransactionsName => 'सबसे बड़े लेन-देन';

  @override
  String get wgtBiggestTransactionsDesc => 'राशि, खर्च या आय के अनुसार शीर्ष 5';

  @override
  String get atLeastOneWidget => 'कम से कम एक विजेट सक्षम होना चाहिए';

  @override
  String get discardChangesConfirm => 'बदलाव रद्द करें?';

  @override
  String get discardChangesBody =>
      'आपके विजेट्स में सहेजे न गए बदलाव हैं। अभी छोड़ने पर वे रद्द हो जाएंगे।';

  @override
  String get keepEditing => 'एडिट करते रहें';

  @override
  String get discardLabel => 'रद्द करें';

  @override
  String get unlockToContinue => 'जारी रखने के लिए अनलॉक करें';

  @override
  String get splashTagline => 'आपकी पर्सनल मनी डायरी';

  @override
  String get tutCh0Title => 'लेन-देन';

  @override
  String get tutCh0Desc => 'आय, खर्च, ट्रांसफर, नोट्स, रसीदें और टैग जोड़ें।';

  @override
  String get tutCh0St0Title => 'राशि दर्ज करें';

  @override
  String get tutCh0St0Desc =>
      'सीधे राशि टाइप करें। बिल्ट-इन एक्सप्रेशन कैलकुलेटर खोलने के लिए कैलकुलेटर आइकन पर टैप करें।';

  @override
  String get tutCh0St1Title => 'लेन-देन का प्रकार';

  @override
  String get tutCh0St1Desc =>
      'आय, खर्च चुनें, या अपने खातों के बीच ट्रांसफर करें।';

  @override
  String get tutCh0St2Title => 'एक श्रेणी चुनें';

  @override
  String get tutCh0St2Desc =>
      'श्रेणियां आपके खर्च को व्यवस्थित करती हैं। मौजूद श्रेणी चुनने या अपनी खुद की बनाने के लिए टैप करें।';

  @override
  String get tutCh0St3Title => 'एक खाता चुनें';

  @override
  String get tutCh0St3Desc =>
      'चुनें कि यह किस वॉलेट या बैंक खाते से संबंधित है।';

  @override
  String get tutCh0St4Title => 'इसे नाम दें';

  @override
  String get tutCh0St4Desc =>
      'टाइप करना शुरू करें और Kuber अपने आप आपके पिछले लेन-देन से सुझाव देगा।';

  @override
  String get tutCh0St5Title => 'स्मार्ट सुझाव';

  @override
  String get tutCh0St5Desc =>
      'एक टैप में नाम, श्रेणी और खाता ऑटो-फ़िल करने के लिए किसी सुझाव पर टैप करें।';

  @override
  String get tutCh0St6Title => 'नोट्स और अटैचमेंट';

  @override
  String get tutCh0St6Desc => 'संदर्भ जोड़ें या अपनी रसीद की फोटो अटैच करें।';

  @override
  String get tutCh0St7Title => 'टैग जोड़ें';

  @override
  String get tutCh0St7Desc =>
      'टैग कस्टम लेबल हैं जो श्रेणियों के आधार पर लेन-देन को समूहीकृत करते हैं।';

  @override
  String get tutCh1Title => 'होम';

  @override
  String get tutCh1Desc =>
      'अपना मासिक स्नैपशॉट देखें और त्वरित कार्यों का उपयोग करें।';

  @override
  String get tutCh1St0Title => 'आपका मासिक स्नैपशॉट';

  @override
  String get tutCh1St0Desc =>
      'एक नज़र में इस महीने का नेट फ्लो। हरा रंग आय है, लाल रंग खर्च है। विस्तार से जानने के लिए टैप करें।';

  @override
  String get tutCh1St1Title => 'प्राइवेसी मोड';

  @override
  String get tutCh1St1Desc =>
      'हर बैलेंस को तुरंत छिपाने के लिए आंख (eye) आइकन पर टैप करें। सार्वजनिक स्थानों के लिए एकदम सही।';

  @override
  String get tutCh1St2Title => 'क्विक ऐड';

  @override
  String get tutCh1St2Desc =>
      'पूरा फॉर्म खोले बिना सेकंडों में लेन-देन लॉग करें। बस टाइप करें और आगे बढ़ें।';

  @override
  String get tutCh1St3Title => 'हाल के लेन-देन';

  @override
  String get tutCh1St3Desc =>
      'आपके पिछले कुछ लेन-देन बैलेंस कार्ड के नीचे दिखाई देते हैं। देखने या एडिट करने के लिए किसी पर भी टैप करें।';

  @override
  String get tutCh1St4Title => 'नेविगेशन';

  @override
  String get tutCh1St4Desc =>
      'होम, हिस्ट्री, एनालिटिक्स और मोर के बीच स्विच करने के लिए बॉटम बार का उपयोग करें।';

  @override
  String get tutCh2Title => 'हिस्ट्री';

  @override
  String get tutCh2Desc =>
      'पिछले लेन-देन को खोजें, फ़िल्टर करें, जांचें और एडिट करें।';

  @override
  String get tutCh2St0Title => 'लेन-देन की टाइमलाइन';

  @override
  String get tutCh2St0Desc =>
      'आपके सभी लेन-देन, दिनांक के अनुसार समूहीकृत। सबसे हालिया सबसे ऊपर।';

  @override
  String get tutCh2St1Title => 'क्विक फ़िल्टर';

  @override
  String get tutCh2St1Desc =>
      'इन चिप्स का उपयोग करके आय, खर्च या ट्रांसफर के अनुसार तुरंत फ़िल्टर करें।';

  @override
  String get tutCh2St2Title => 'फ़िल्टर';

  @override
  String get tutCh2St2Desc =>
      'एक साथ दिनांक सीमा, खाते, श्रेणी या टैग द्वारा खोजने के लिए फ़िल्टर आइकन पर टैप करें।';

  @override
  String get tutCh2St3Title => 'एडिट करने के लिए टैप करें';

  @override
  String get tutCh2St3Desc =>
      'पूरा विवरण देखने, फ़ील्ड एडिट करने या इसे हटाने के लिए किसी भी लेन-देन पर टैप करें।';

  @override
  String get tutCh3Title => 'एनालिटिक्स';

  @override
  String get tutCh3Desc => 'ट्रेंड पहचानें और समझें कि आपका पैसा कहां जाता है।';

  @override
  String get tutCh3St0Title => 'सबसे पहले दिनांक सीमा सेट करें';

  @override
  String get tutCh3St0Desc =>
      'डिफ़ॉल्ट रूप से केवल आज का डेटा दिखाया जाता है। इस पिल पर टैप करें और \"All time\" चुनें ताकि नीचे दिए गए चार्ट में ग्राफ़ के लिए कुछ हो।';

  @override
  String get tutCh3St1Title => 'आपका वित्तीय स्नैपशॉट';

  @override
  String get tutCh3St1Desc =>
      'हर महीने आपका पैसा कहां जाता है, इसका विज़ुअल ब्रेकडाउन।';

  @override
  String get tutCh3St2Title => 'खर्च के रुझान';

  @override
  String get tutCh3St2Desc =>
      'दैनिक खर्च दिखाने वाला एक बार चार्ट। 7-दिन और कस्टम समय सीमा के बीच स्विच करें।';

  @override
  String get tutCh3St3Title => 'श्रेणी के अनुसार ब्रेकडाउन';

  @override
  String get tutCh3St3Desc =>
      'एक नज़र में देखें कि कौन सी श्रेणियां आपके बजट का सबसे अधिक हिस्सा खाती हैं।';

  @override
  String get tutCh3St4Title => 'फ़िल्टर लागू रहते हैं';

  @override
  String get tutCh3St4Desc =>
      'हिस्ट्री पेज पर आपके द्वारा सेट किया गया कोई भी फ़िल्टर आपके एनालिटिक्स व्यू को भी अपडेट करता है।';

  @override
  String get tutCh4Title => 'अधिक और सेटिंग्स';

  @override
  String get tutCh4Desc =>
      'Kuber को कस्टमाइज़ करें, डेटा प्रबंधित करें और गहराई से टूल एक्सप्लोर करें।';

  @override
  String get tutCh4St0Title => 'बजट';

  @override
  String get tutCh4St0Desc =>
      'प्रति श्रेणी मासिक खर्च सीमा निर्धारित करें। Kuber स्वचालित रूप से आपकी प्रगति को ट्रैक करता है।';

  @override
  String get tutCh4St1Title => 'Kuber से पूछें';

  @override
  String get tutCh4St1Desc =>
      'आपका ऑन-डिवाइस AI असिस्टेंट। निजी तौर पर अपने खर्च के बारे में सवाल पूछें।';

  @override
  String get tutCh4St2Title => 'सेटिंग्स और आपका डेटा';

  @override
  String get tutCh4St2Desc =>
      'एक्सपोर्ट, इंपोर्ट और बैकअप सेटिंग्स में मिलेंगे। सब कुछ आपके डिवाइस पर ही रहता है।';

  @override
  String get tutorialUpper => 'ट्यूटोरियल';

  @override
  String get pickChapter => 'एक चैप्टर चुनें।';

  @override
  String get pickChapterSubtitle =>
      'पांच त्वरित चैप्टर, प्रत्येक लगभग 2 मिनट के। कहीं से भी शुरू करें।';

  @override
  String get startFromBeginning => 'शुरुआत से शुरू करें →';

  @override
  String get skipTutorialConfirm => 'ट्यूटोरियल छोड़ें?';

  @override
  String get keepGoing => 'जारी रखें';

  @override
  String get skipLabel => 'छोड़ें';

  @override
  String get replayHint =>
      'आप इसे हमेशा सेटिंग्स → ट्यूटोरियल से दोबारा चला सकते हैं।';

  @override
  String get replayHintApp =>
      'आप इसे हमेशा सेटिंग्स → ऐप ट्यूटोरियल से दोबारा चला सकते हैं।';

  @override
  String tutStepsAndMin(String count, String mins) {
    return '$count स्टेप्स · ~$mins मिनट';
  }

  @override
  String chapterDoneTitle(String num) {
    return 'चैप्टर $num पूरा हुआ! 🎉';
  }

  @override
  String get endTutorial => 'ट्यूटोरियल समाप्त करें';

  @override
  String readyToStart(String title) {
    return 'क्या आप \"$title\" शुरू करने के लिए तैयार हैं?';
  }

  @override
  String get exitTutorialConfirm => 'ट्यूटोरियल से बाहर निकलें?';

  @override
  String get exitLabel => 'बाहर निकलें';

  @override
  String chapterXofY(String current, String total) {
    return '$total में से $current चैप्टर';
  }

  @override
  String get skipTour => 'टूर छोड़ें';

  @override
  String get nextArrow => 'अगला ›';

  @override
  String get incShort => 'आय';

  @override
  String get expShort => 'व्यय';

  @override
  String get disbursedOn => 'इस दिन वितरित किया गया';

  @override
  String get emiDebitedFrom => 'यहां से EMI काटी गई';

  @override
  String get searchAccountsHint => 'खाते खोजें...';

  @override
  String noAccountsMatch(String query) {
    return '\'$query\' से कोई खाता मेल नहीं खाता';
  }

  @override
  String get monthlyNetAutomation => 'मासिक शुद्ध';

  @override
  String get disableAccount => 'खाता बंद करें';

  @override
  String get enableAccount => 'खाता चालू करें';

  @override
  String get accountHidden => 'खाता छिपाया गया';

  @override
  String get accountRestored => 'खाता वापस लाया गया';

  @override
  String get disableAccountConfirm =>
      'यह खाता पिकर और होम कार्ड से छिपा दिया जाएगा। आप इसे कभी भी फिर से चालू कर सकते हैं।';

  @override
  String get hiddenChip => 'छिपा';

  @override
  String get shareStory => 'कहानी शेयर करें';

  @override
  String get shareAsImage => 'छवि के रूप में शेयर करें';

  @override
  String get shareAsText => 'टेक्स्ट के रूप में शेयर करें';

  @override
  String get confirmLabel => 'पुष्टि करें';

  @override
  String get sourceLabel => 'स्रोत';

  @override
  String get sourceSms => 'SMS इम्पोर्ट';

  @override
  String get sourceRecurring => 'आवर्ती';

  @override
  String get sourceLentBorrowed => 'उधार दिया या लिया';

  @override
  String get sourceLoan => 'लोन';

  @override
  String get sourceInvestment => 'निवेश / SIP';

  @override
  String get sourceQuickAdd => 'क्विक ऐड';

  @override
  String get sourceManual => 'आपके द्वारा दर्ज';

  @override
  String get sourceBalanceAdjustment => 'बैलेंस समायोजन';

  @override
  String get viewOriginalSms => 'मूल SMS देखें';

  @override
  String get accountTypeLabel => 'खाते का प्रकार';

  @override
  String get accountNumberLabel => 'खाता संख्या';

  @override
  String get yesLabel => 'हाँ';

  @override
  String get noLabel => 'नहीं';

  @override
  String get lastTransactionLabel => 'आखिरी लेनदेन';

  @override
  String get budgetStatusLabel => 'बजट स्थिति';

  @override
  String get setBudgetForCategory => 'इस श्रेणी के लिए बजट सेट करें';

  @override
  String get usageCountLabel => 'उपयोग संख्या';

  @override
  String get firstUsedLabel => 'पहली बार उपयोग';

  @override
  String get lastUsedLabel => 'आखिरी उपयोग';

  @override
  String get viewTaggedTransactions => 'टैग किए गए लेनदेन देखें';

  @override
  String get accountLabel => 'खाता';

  @override
  String get dateTimeTitle => 'तारीख और समय';

  @override
  String get originalSmsLabel => 'मूल SMS';

  @override
  String transactionsCountValue(int count) {
    return '$count लेनदेन';
  }

  @override
  String get editAccountSubtitle => 'खाता विवरण अपडेट करें';

  @override
  String get accountNameLabel => 'खाता नाम';

  @override
  String get accountNameHint => 'खाता नाम';

  @override
  String get accountTypeBank => 'बैंक';

  @override
  String get accountTypeCash => 'नकद';

  @override
  String get accountTypeCreditCard => 'क्रेडिट कार्ड';

  @override
  String get accountTypeLockedTitle => 'खाता प्रकार निश्चित है';

  @override
  String get accountTypeLockedBody =>
      'खाता बनने के बाद उसका प्रकार नहीं बदला जा सकता। किसी अन्य प्रकार के लिए, एक नया खाता बनाएँ।';

  @override
  String get accountTypeLockedTooltip => 'यह लॉक क्यों है?';

  @override
  String get accountIdentifierLabel => 'खाता संख्या / पहचानकर्ता';

  @override
  String get accountIdentifierHint => 'अंतिम 4 अंक या पूरा नंबर';

  @override
  String get accountIdentifierHelper =>
      'अंतिम 4 अंक या पूरा नंबर। SMS आयात मिलान के लिए उपयोग किया जाता है।';

  @override
  String get makeDefaultAccount => 'इसे डिफ़ॉल्ट खाता बनाएँ';

  @override
  String get makeDefaultAccountSub =>
      'क्विक ऐड, वॉइस ऐड या Ask Kuber से लेन-देन जोड़ते समय पहले से चयनित।';

  @override
  String get currentBalanceLabel => 'वर्तमान शेष';

  @override
  String get limitSpentLabel => 'खर्च की गई सीमा';

  @override
  String get totalLimitLabel => 'कुल सीमा';

  @override
  String get totalLimitHelper =>
      'कार्ड की कुल क्रेडिट सीमा। इसे बदलने से कोई समायोजन नहीं बनेगा।';

  @override
  String get balanceAdjustHelper =>
      'इसे बदलने से अंतर के लिए एक शेष समायोजन लेन-देन बनेगा।';

  @override
  String adjustmentWillBeCredited(String amount) {
    return '$amount का एक शेष समायोजन जमा किया जाएगा।';
  }

  @override
  String adjustmentWillBeDebited(String amount) {
    return '$amount का एक शेष समायोजन काटा जाएगा।';
  }

  @override
  String get disableAccountToggle => 'खाता अक्षम करें';

  @override
  String get disableAccountHelper =>
      'पिकर और होम कार्ड से छिपा हुआ। मौजूदा लेन-देन बने रहते हैं।';

  @override
  String get accountDisabledToggle => 'खाता अक्षम है';

  @override
  String get accountDisabledHelper =>
      'यह खाता छिपा हुआ है। इसे फिर से दिखाने के लिए बंद करें।';

  @override
  String get accountUpdated => 'खाता अपडेट किया गया';

  @override
  String get couldntLoadBalance => 'शेष लोड नहीं हो सका';

  @override
  String get pickNewDefaultTitle => 'एक नया डिफ़ॉल्ट खाता चुनें';

  @override
  String get pickNewDefaultBody =>
      'यह आपका डिफ़ॉल्ट खाता है। इसे हटाने से पहले एक विकल्प चुनें।';

  @override
  String get adjustmentModalTitle => 'समायोजन लेन-देन बनाएँ?';

  @override
  String adjustmentModalBody(String noun, String from, String to, String diff) {
    return '$noun $from से $to में बदल रहा है। $diff के लिए एक शेष समायोजन लेन-देन बनाया जाएगा।';
  }

  @override
  String adjustmentModalChip(String nounCap, String direction, String diff) {
    return '$nounCap $diff $direction। यह आय या व्यय के रूप में नहीं गिना जाएगा।';
  }

  @override
  String get adjustmentCreateAndSave => 'बनाएँ और सहेजें';

  @override
  String get valueNounBalance => 'शेष';

  @override
  String get valueNounLimitSpent => 'खर्च की गई सीमा';

  @override
  String get valueNounBalanceCap => 'शेष';

  @override
  String get valueNounLimitSpentCap => 'खर्च की गई सीमा';

  @override
  String get adjustmentIncreasedBy => 'से बढ़ा';

  @override
  String get adjustmentDecreasedBy => 'से घटा';

  @override
  String get dangerZone => 'खतरनाक क्षेत्र';

  @override
  String get themeModeSectionLabel => 'मोड';

  @override
  String get themeFamilyDescSignature => 'क्लासिक कुबेर लुक।';

  @override
  String get themeFamilyDescFlewtube => 'चटख और मज़ेदार।';

  @override
  String get themeFamilyDescWoofsapp => 'दोस्ताना और जाना-पहचाना।';

  @override
  String get themeFamilyDescPurrhub => 'गहरे काले पर बोल्ड पीला।';

  @override
  String get themeFamilyDescHonkpe => 'रिच और पेमेंट जैसा अहसास।';

  @override
  String get themeFamilyDescSqueakdin => 'सधा हुआ, काम-केंद्रित।';

  @override
  String get themeFamilyDescOinkzon => 'गर्म और शॉपिंग वाला अंदाज़।';

  @override
  String get applyLabel => 'लागू करें';

  @override
  String get speedDialNote => 'कुबेर नोट जोड़ें';

  @override
  String get billingCycle => 'बिलिंग चक्र';

  @override
  String get billGenerationDaySection => 'बिल बनने का दिन';

  @override
  String get paymentDueDaySection => 'भुगतान की अंतिम तिथि';

  @override
  String get remindMe => 'मुझे याद दिलाएं';

  @override
  String get billReminderSub => 'बिल बनने वाले दिन सूचित करें';

  @override
  String get dueReminderSub => 'भुगतान की अंतिम तिथि पर सूचित करें';

  @override
  String get billGenerationLabel => 'बिल बनना';

  @override
  String get paymentDueLabel => 'भुगतान देय';

  @override
  String dayOfEveryMonth(String ordinal) {
    return 'हर महीने की $ordinal';
  }

  @override
  String billDueCrossMonthHint(String billOrdinal, String dueOrdinal) {
    return 'बिल $billOrdinal को बनता है और भुगतान $dueOrdinal को देय है, इसलिए भुगतान अगले महीने में आता है।';
  }

  @override
  String get rangeFrom => 'से';

  @override
  String get rangeTo => 'तक';

  @override
  String get changeView => 'व्यू बदलें';

  @override
  String get iconAndColour => 'आइकन और रंग';

  @override
  String get chooseIcon => 'आइकन चुनें';

  @override
  String get chooseColour => 'रंग चुनें';

  @override
  String get budgetsTitle => 'बजट';

  @override
  String get activeBudgetsSection => 'सक्रिय';

  @override
  String get pausedAndEnded => 'रुके और समाप्त';

  @override
  String get gainLabel => 'लाभ';

  @override
  String get returnLabel => 'रिटर्न';

  @override
  String moreCountAccounts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाते',
      one: '1 खाता',
    );
    return '$_temp0';
  }

  @override
  String moreCountCategories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count श्रेणियाँ',
      one: '1 श्रेणी',
    );
    return '$_temp0';
  }

  @override
  String moreCountTags(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टैग',
      one: '1 टैग',
    );
    return '$_temp0';
  }

  @override
  String moreCountActive(int count) {
    return '$count सक्रिय';
  }

  @override
  String moreCountRules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नियम',
      one: '1 नियम',
    );
    return '$_temp0';
  }

  @override
  String moreCountOpen(int count) {
    return '$count खुले';
  }

  @override
  String moreCountHoldings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count होल्डिंग्स',
      one: '1 होल्डिंग',
    );
    return '$_temp0';
  }

  @override
  String get netBalanceUpper => 'शुद्ध शेष';

  @override
  String get netWorthUpper => 'कुल संपत्ति';

  @override
  String nothingMatchesQuery(Object query) {
    return '\"$query\" से कुछ भी मेल नहीं खाता।';
  }

  @override
  String get searchBudgetsHint => 'बजट खोजें';

  @override
  String get searchRecurringHint => 'आवर्ती खोजें';

  @override
  String get searchLoansHint => 'लोन खोजें';

  @override
  String get searchLedgerHint => 'लोग खोजें';

  @override
  String get searchInvestmentsHint => 'निवेश खोजें';

  @override
  String get textSizeTitle => 'टेक्स्ट का आकार';

  @override
  String get textSizeDesc => 'टेक्स्ट बड़ा या छोटा करें';

  @override
  String get textSizeSmall => 'छोटा';

  @override
  String get textSizeCompact => 'कॉम्पैक्ट';

  @override
  String get textSizeDefault => 'डिफ़ॉल्ट';

  @override
  String get textSizeLarge => 'बड़ा';

  @override
  String get textSizeExtraLarge => 'बहुत बड़ा';

  @override
  String get textSizePreviewUpper => 'पूर्वावलोकन';

  @override
  String get textSizePreviewBody =>
      'Kuber के साथ रोज़ के खर्च ट्रैक करें, बजट संभालें और अपने लक्ष्य पाएं।';

  @override
  String get textSizePreviewMeta => 'किराना · आज';

  @override
  String get homeV2GsTitle => 'चलिए Kuber सेट करें';

  @override
  String get homeV2GsBodyTwoDone => 'बस थोड़ा और। एक कदम बाकी।';

  @override
  String get homeV2GsStep2 => 'खुद एक लेनदेन जोड़ें';

  @override
  String get homeV2GsStep3 => 'अपना शुरुआती बैलेंस सेट करें';

  @override
  String get homeV2GsDoneTitle => 'आप तैयार हैं';

  @override
  String get homeV2GsDoneBody =>
      'जैसे-जैसे आप इस्तेमाल करेंगे, Kuber आपके होम पर और चीज़ें जोड़ेगा।';

  @override
  String get homeV2GsActAdd => 'लेनदेन जोड़ें';

  @override
  String get homeV2GsActBalance => 'बैलेंस सेट करें';

  @override
  String get homeV2GsCloseA11y => 'शुरुआत करें कार्ड बंद करें';

  @override
  String get homeV2GsClosedSnack =>
      'शुरुआत करें कार्ड छिपा दिया गया। आप इसे सेटिंग से फिर दिखा सकते हैं।';

  @override
  String get homeV2ActUndo => 'पहले जैसा करें';

  @override
  String get homeV2SetGsTitle => 'शुरुआत करें कार्ड';

  @override
  String get homeV2SetGsSub => 'होम पर सेटअप के कदम दिखाएं';

  @override
  String get homeV2SetSgTitle => 'होम पर सुझाव';

  @override
  String get homeV2SetSgSub => 'आपके अपने लेनदेन पर आधारित सुझाव';

  @override
  String homeV2WBalanceEmpty(String month) {
    return '$month में आया और गया पैसा यहां दिखेगा।';
  }

  @override
  String get homeV2WBalanceEmptyAct => 'लेनदेन जोड़ें';

  @override
  String get homeV2WRecentEmptyBody => 'आपके हाल के लेनदेन यहां दिखेंगे।';

  @override
  String get homeV2WRecentEmptyAct => 'SMS से इम्पोर्ट करें';

  @override
  String homeV2WEditMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और विजेट उपलब्ध हैं।',
      one: '1 और विजेट उपलब्ध है।',
    );
    return '$_temp0';
  }

  @override
  String get homeV2EdSecOn => 'आपके होम पर';

  @override
  String get homeV2EdSgTitle => 'सुझाव';

  @override
  String get homeV2EdSgSub => 'आपके अपने लेनदेन से सुझाव। हमेशा सबसे ऊपर।';

  @override
  String get homeV2EdSecAuto => 'लेन-देन जोड़ने पर चालू होंगे';

  @override
  String get homeV2EdSecMore => 'और विजेट';

  @override
  String get homeV2EdAutoNote =>
      'दिखाने को कुछ होते ही ये खुद दिखने लगते हैं। अभी दिखाने के लिए किसी एक को चालू करें।';

  @override
  String get homeV2EdAutoStories => 'पहली मनी स्टोरी तैयार होने पर चालू होगा';

  @override
  String get homeV2EdAutoStats => 'एक हफ़्ते के खर्च के बाद चालू होगा';

  @override
  String get homeV2EdAutoAccounts => 'बैंक खाता जोड़ने पर चालू होगा';

  @override
  String get homeV2EdAutoChart => '3 अलग-अलग दिन खर्च के बाद चालू होगा';

  @override
  String get homeV2EdAutoSms => 'बैंक SMS इंतज़ार में होने पर चालू होगा';

  @override
  String get homeV2EdAutoEvents =>
      'पहले रिमाइंडर, EMI, SIP या आवर्ती भुगतान के साथ चालू होगा';

  @override
  String get homeV2EdAutoBudget => 'पहले बजट के साथ चालू होगा';

  @override
  String get homeV2EdAutoNotes => 'पहले नोट के साथ चालू होगा';

  @override
  String get homeV2SgNotNow => 'अभी नहीं';

  @override
  String get homeV2SgDismissA11y => 'यह फिर से सुझाव न दें';

  @override
  String get homeV2SgDismissedSnack => 'ठीक है। Kuber यह फिर से नहीं सुझाएगा।';

  @override
  String homeV2SgRecTitle(String merchant) {
    return '$merchant हर महीने दिखता है';
  }

  @override
  String homeV2SgRecBody(String amount, int months) {
    return '$months महीनों से लगभग एक ही तारीख को $amount। इसे आवर्ती के रूप में जोड़ें ताकि देय होने से पहले दिखे।';
  }

  @override
  String get homeV2SgRecAct => 'आवर्ती के रूप में जोड़ें';

  @override
  String homeV2SgRecDone(String merchant) {
    return '$merchant अब एक आवर्ती भुगतान है।';
  }

  @override
  String get homeV2SgLoanTitle => 'EMI भर रहे हैं?';

  @override
  String homeV2SgLoanBody(String lender) {
    return 'आपके SMS में $lender को EMI भुगतान दिख रहे हैं। बाकी रकम देखने के लिए लोन जोड़ें।';
  }

  @override
  String get homeV2SgLoanAct => 'लोन जोड़ें';

  @override
  String get homeV2SgLoanDone => 'लोन जोड़ा गया।';

  @override
  String get homeV2SgInvTitle => 'SIP से निवेश कर रहे हैं?';

  @override
  String homeV2SgInvBody(String amount) {
    return 'आपके SMS में हर महीने $amount का SIP दिख रहा है। सारे निवेश एक जगह देखने के लिए इसे जोड़ें।';
  }

  @override
  String get homeV2SgInvAct => 'निवेश जोड़ें';

  @override
  String get homeV2SgInvDone => 'निवेश जोड़ा गया।';

  @override
  String homeV2SgLedTitle(String name) {
    return 'क्या आपने $name को पैसे उधार दिए?';
  }

  @override
  String homeV2SgLedBody(String name, String amount) {
    return 'इस महीने आपने $name को $amount भेजे। उधार में इसका हिसाब रखें।';
  }

  @override
  String get homeV2SgLedNoteTitle => 'उधार दिए पैसों का हिसाब रखें?';

  @override
  String homeV2SgLedNoteBody(String note) {
    return 'आपके नोट \"$note\" में पैसे उधार देने की बात है। भूलें नहीं, इसलिए इसे उधार में जोड़ें।';
  }

  @override
  String get homeV2SgLedAct => 'हिसाब रखें';

  @override
  String get homeV2SgLedDone => 'उधार में जोड़ा गया।';

  @override
  String homeV2SgBudTitle(String category) {
    return '$category के लिए बजट सेट करें?';
  }

  @override
  String homeV2SgBudBody(String amount, String category) {
    return 'पिछले 30 दिनों में आपने $category पर $amount खर्च किए। बजट बताता है कि आप सीमा के कितने करीब हैं।';
  }

  @override
  String get homeV2SgBudAct => 'बजट सेट करें';

  @override
  String homeV2SgBudDone(String category) {
    return '$category के लिए बजट सेट हो गया।';
  }

  @override
  String homeV2SgCcTitle(String card) {
    return '$card के लिए बिलिंग तारीख जोड़ें';
  }

  @override
  String get homeV2SgCcBody =>
      'फिर Kuber इस साइकिल का खर्च और बिल की देय तारीख दिखा सकेगा।';

  @override
  String get homeV2SgCcAct => 'बिलिंग तारीख सेट करें';

  @override
  String get homeV2SgCcDone => 'बिलिंग तारीख सहेजी गई।';

  @override
  String get homeV2SgAskTitle => 'अपने पैसों के बारे में Kuber से पूछें';

  @override
  String get homeV2SgAskBody =>
      'ऐसा सवाल पूछकर देखें: \"पिछले महीने मैंने खाने पर कितना खर्च किया?\"';

  @override
  String get homeV2SgAskAct => 'Kuber से पूछें';

  @override
  String get homeV2SgVoiceTitle => 'बोलकर लेनदेन जोड़ें';

  @override
  String get homeV2SgVoiceBody =>
      'क्विक ऐड में माइक दबाएं और कुछ ऐसा बोलें: \"200 लंच के लिए\"।';

  @override
  String get homeV2SgVoiceAct => 'आज़माएं';

  @override
  String get homeV2SgWidgetTitle => 'Kuber को अपनी होम स्क्रीन पर लगाएं';

  @override
  String get homeV2SgWidgetBody =>
      'ऐप खोले बिना इस महीने का खर्च देखें और लेनदेन जोड़ें।';

  @override
  String get homeV2SgWidgetAct => 'विजेट जोड़ें';

  @override
  String get homeV2SgCardsTitle => 'अपने कार्ड Kuber Cards में रखें';

  @override
  String get homeV2SgCardsBody =>
      'कार्ड की जानकारी अपने PIN या फ़िंगरप्रिंट के पीछे सहेजें। यह इसी फ़ोन पर रहती है।';

  @override
  String get homeV2SgCardsAct => 'Kuber Cards सेट करें';

  @override
  String get homeV33TourName => 'Kuber क्यों?';

  @override
  String get homeV33TourMoreSub =>
      'खर्च ट्रैक करना कैसे काम करता है, और Kuber कैसे मदद करता है';

  @override
  String get homeV33TourCardBody =>
      'हर खर्च ट्रैक करने से क्या फ़ायदा है, और Kuber क्या कर सकता है।';

  @override
  String get homeV33TourCardAct => 'दिखाएँ';

  @override
  String get homeV33TourCardHideA11y => 'यह कार्ड छिपाएँ';

  @override
  String get homeV33TourCardHidden => 'Kuber क्यों? आपको More में मिलेगा।';

  @override
  String get homeV33TourNext => 'आगे';

  @override
  String get homeV33TourDone => 'हो गया';

  @override
  String homeV33TourPageA11y(int page, int total) {
    return 'पेज $page / $total';
  }

  @override
  String get homeV33P1Title => 'हर खर्च लिखने की आदत डालें।';

  @override
  String get homeV33P1SubSms =>
      'छोटे खर्च भी मायने रखते हैं। लिखना आसान है, और बैंक SMS ज़्यादातर खर्च खुद जोड़ देते हैं।';

  @override
  String get homeV33P1Sub =>
      'छोटे खर्च भी मायने रखते हैं। Kuber इन्हें लिखना आसान बनाता है।';

  @override
  String get homeV33P1Try => 'लेन-देन जोड़ें';

  @override
  String get homeV33P1ColDate => 'तारीख';

  @override
  String get homeV33P1ColAmount => 'रकम';

  @override
  String get homeV33P1ColSpent => 'किस पर';

  @override
  String get homeV33P1ColCat => 'श्रेणी';

  @override
  String get homeV33P1A11y =>
      'नोटबुक में लिखे तीन खर्च Kuber के लेन-देन बन जाते हैं, हर एक श्रेणी और खाते के साथ।';

  @override
  String get homeV33DFood => 'फ़ूड डिलीवरी';

  @override
  String get homeV33DAuto => 'ऑटो की सवारी';

  @override
  String get homeV33DMovie => 'मूवी टिकट';

  @override
  String get homeV33DCoffee => 'कॉफ़ी';

  @override
  String get homeV33DGroc => 'किराना';

  @override
  String get homeV33CFood => 'खाना';

  @override
  String get homeV33CTransport => 'यात्रा';

  @override
  String get homeV33CFun => 'मनोरंजन';

  @override
  String get homeV33CShopping => 'शॉपिंग';

  @override
  String get homeV33ABank => 'बैंक';

  @override
  String get homeV33ACash => 'नकद';

  @override
  String get homeV33ACard => 'क्रेडिट कार्ड';

  @override
  String get homeV33DBankName => 'आपका बैंक';

  @override
  String get homeV33P2Title => 'हर खाता। क्रेडिट कार्ड भी।';

  @override
  String get homeV33P2Sub =>
      'बैंक, नकद और कार्ड, बिलिंग साइकिल और देय तारीखों के साथ। कोई भी श्रेणी जोड़ें।';

  @override
  String get homeV33P2Try => 'खाते खोलें';

  @override
  String get homeV33P2Balance => 'बैलेंस';

  @override
  String get homeV33P2Due => 'देय';

  @override
  String homeV33P2Cycle(String start, String end) {
    return 'बिलिंग साइकिल $start से $end';
  }

  @override
  String homeV33P2DueOn(String date) {
    return 'देय $date';
  }

  @override
  String get homeV33P2PetCare => 'पालतू देखभाल';

  @override
  String get homeV33P2A11y =>
      'बैंक खाता, नकद और क्रेडिट कार्ड अपना बैलेंस दिखाते हैं। कार्ड अपनी बिलिंग साइकिल और देय तारीख दिखाता है। एक नई श्रेणी, पालतू देखभाल, बाकी श्रेणियों में जुड़ती है।';

  @override
  String get homeV33P3Title => 'सिर्फ़ खर्च से ज़्यादा ट्रैक करें।';

  @override
  String get homeV33P3Sub =>
      'बजट, निवेश, लोन, दिया या लिया पैसा, और सब्सक्रिप्शन।';

  @override
  String get homeV33P3Try => 'आने वाले इवेंट खोलें';

  @override
  String get homeV33P3Budget => 'खाने का बजट';

  @override
  String homeV33P3BudgetOf(String spent, String limit) {
    return '$limit में से $spent';
  }

  @override
  String get homeV33P3Inv => 'निवेश';

  @override
  String get homeV33P3InvTypes => 'SIP, शेयर, FD और भी बहुत कुछ';

  @override
  String get homeV33P3Loan => 'होम लोन';

  @override
  String homeV33P3LoanSub(String amount, int paid, int total) {
    return 'EMI $amount · $total में से $paid';
  }

  @override
  String homeV33P3Lent(String name) {
    return '$name पर आपका बकाया';
  }

  @override
  String homeV33P3Borrowed(String name) {
    return 'आप पर $name का बकाया';
  }

  @override
  String get homeV33P3Subs => 'स्ट्रीमिंग प्लान';

  @override
  String homeV33P3SubsSub(String amount) {
    return '$amount प्रति माह';
  }

  @override
  String homeV33P3Renews(String date) {
    return '$date को रिन्यू';
  }

  @override
  String homeV33P3Next(String date) {
    return 'अगला $date';
  }

  @override
  String get homeV33P3A11y =>
      'बजट भरता है, निवेश बढ़ता है, लोन की EMI भरी जाती है, दिया और लिया पैसा दिखता है, और सब्सक्रिप्शन रिन्यू होता है।';

  @override
  String get homeV33P4Title => 'आपका खर्च, एक नज़र में।';

  @override
  String get homeV33P4Sub =>
      'हर लेन-देन एक खोजने लायक हिस्ट्री में, उसे समझने के कई तरीकों के साथ।';

  @override
  String get homeV33P4Try => 'एनालिटिक्स खोलें';

  @override
  String get homeV33P4Search => 'खोजें';

  @override
  String get homeV33P4Query => 'खाना';

  @override
  String get homeV33P4Today => 'आज';

  @override
  String get homeV33P4Yesterday => 'कल';

  @override
  String get homeV33P4ByCat => 'श्रेणी के अनुसार';

  @override
  String get homeV33P4Monthly => 'मासिक';

  @override
  String get homeV33P4Compare => 'तुलना';

  @override
  String get homeV33P4A11y =>
      'खोजने लायक हिस्ट्री खाने तक सिमट जाती है। फिर चार्ट श्रेणी के अनुसार, महीने के अनुसार, और इस महीने बनाम पिछले महीने का खर्च दिखाते हैं।';

  @override
  String get homeV33P5Title => 'जब चाहें, और आगे बढ़ें।';

  @override
  String get homeV33P5Ask => 'Ask Kuber';

  @override
  String get homeV33P5AskLine =>
      'अपने पैसे के बारे में पूछें, जवाब आपके फ़ोन पर।';

  @override
  String get homeV33P5Cards => 'Kuber Cards';

  @override
  String get homeV33P5CardsLine =>
      'आपके कार्ड, एन्क्रिप्ट किए हुए और आपके फ़ोन पर रखे हुए।';

  @override
  String get homeV33P5Notes => 'Kuber Notes';

  @override
  String get homeV33P5NotesLine =>
      'नोट्स जो हिसाब लगाते हैं और लेन-देन जोड़ते हैं।';

  @override
  String get homeV33P5Calc => 'कैलकुलेटर और टूल्स';

  @override
  String get homeV33P5CalcLine => 'EMI, SIP, टैक्स और भी बहुत कुछ।';

  @override
  String get homeV33P5Rem => 'रिमाइंडर';

  @override
  String get homeV33P5RemLine => 'कोई बिल न छूटे।';

  @override
  String get homeV33P5Try => 'Signature टूल्स खोलें';

  @override
  String get homeV33P5AskQ => 'इस महीने खाने पर कितना खर्च हुआ?';

  @override
  String homeV33P5AskA(String amount) {
    return 'अब तक $amount, आपके खाने के बजट का 70%।';
  }

  @override
  String get homeV33P5NoteName => 'गोवा ट्रिप';

  @override
  String get homeV33P5Hotel => 'होटल';

  @override
  String get homeV33P5Taxi => 'टैक्सी';

  @override
  String get homeV33P5Travel => 'यात्रा';

  @override
  String get homeV33P5SipCalc => 'SIP कैलकुलेटर';

  @override
  String homeV33P5PerMonth(String amount) {
    return '$amount प्रति माह';
  }

  @override
  String homeV33P5Rate(int rate) {
    return '$rate% सालाना';
  }

  @override
  String homeV33P5Years(int n) {
    return '$n साल';
  }

  @override
  String get homeV33P5RemTitle => 'बिजली का बिल';

  @override
  String homeV33P5RemDue(String amount) {
    return 'कल देय · $amount';
  }

  @override
  String get homeV33P5A11y =>
      'Ask Kuber एक सवाल का जवाब देता है, एक कार्ड पलटता है, एक नोट जोड़ लगाकर लेन-देन बनता है, एक कैलकुलेटर नतीजा दिखाता है, और बिल का रिमाइंडर आता है।';

  @override
  String get homeV33EdNeedsTxn => 'आपके पहले लेन-देन के बाद दिखेगा';

  @override
  String get homeV33SgQuickTitle => 'Quick Add से एक लाइन में जोड़ें';

  @override
  String get homeV33SgQuickBody =>
      '\"250 lunch\" जैसा कुछ लिखें या माइक दबाकर बोलें। Kuber उसे लेन-देन बना देता है।';

  @override
  String get homeV33SgQuickAct => 'Quick Add आज़माएँ';

  @override
  String get homeV33SgSmsTitle => 'बैंक SMS से खर्च अपने आप जोड़ें';

  @override
  String get homeV33SgSmsBody =>
      'Kuber इस फ़ोन पर बैंक SMS पढ़कर ज़्यादातर लेन-देन आपके लिए जोड़ सकता है। वे आपके फ़ोन से बाहर नहीं जाते।';

  @override
  String get homeV33SgSmsAct => 'SMS से इंपोर्ट करें';

  @override
  String get homeV33GsBodyFresh =>
      'अपने खाते देखें, फिर अपना पहला लेन-देन जोड़ें। बस एक मिनट लगेगा।';

  @override
  String homeV33GsProgress(int done) {
    return '2 में से $done पूरे';
  }

  @override
  String get homeV33GsActAccounts => 'खाते देखें';

  @override
  String get homeV33GsStepAccounts => 'खाते सेट करें';

  @override
  String freqEveryNWeeks(String count) {
    return 'हर $count हफ़्ते';
  }

  @override
  String freqEveryNMonths(String count) {
    return 'हर $count महीने';
  }

  @override
  String freqEveryNYears(String count) {
    return 'हर $count साल';
  }

  @override
  String get weeksLabel => 'हफ़्ते';

  @override
  String get monthsLabel => 'महीने';

  @override
  String get yearsLabel => 'साल';

  @override
  String get intervalInvalid => '1 या उससे बड़ी पूरी संख्या डालें';

  @override
  String cadenceThen(String interval) {
    return 'फिर $interval';
  }

  @override
  String get notifItemMissing => 'यह आइटम अब मौजूद नहीं है।';

  @override
  String nextBackupOn(String date) {
    return 'अगला: $date, ऐप खुलने पर';
  }

  @override
  String get nextBackupNextOpen => 'अगला: अगली बार ऐप खुलने पर';

  @override
  String get backupsAreOn => 'बैकअप चालू है';

  @override
  String get backupsAreOnDesc =>
      'पहला शेड्यूल्ड बैकअप अगली बार ऐप खुलने पर चलेगा। या अभी बैकअप लें।';

  @override
  String get msWhenTitle => 'कब';

  @override
  String get msWhenTitleEmi => 'EMI शेड्यूल';

  @override
  String get msWhenTitleReminder => 'दोहराएं';

  @override
  String get msWhenDaily => 'रोज़';

  @override
  String get msWhenWeekly => 'हर हफ़्ते';

  @override
  String get msWhenMonthly => 'हर महीने';

  @override
  String get msWhenQuarterly => 'हर तिमाही';

  @override
  String get msWhenHalfYearly => 'हर 6 महीने';

  @override
  String get msWhenYearly => 'हर साल';

  @override
  String get msWhenCustom => 'कस्टम';

  @override
  String get msWhenOnce => 'एक बार';

  @override
  String get msWhenEvery => 'हर';

  @override
  String get msWhenUnitDays => 'दिन';

  @override
  String get msWhenUnitWeeks => 'हफ़्ते';

  @override
  String get msWhenUnitMonths => 'महीने';

  @override
  String get msWhenUnitYears => 'साल';

  @override
  String get msWhenStartsOn => 'शुरू होगा';

  @override
  String get msWhenOnDay => 'तारीख';

  @override
  String msWhenOnDayValue(String ordinal) {
    return 'महीने की $ordinal तारीख';
  }

  @override
  String get msWhenOn => 'दिन';

  @override
  String get msWhenEnds => 'खत्म होगा';

  @override
  String get msWhenEndsNever => 'कभी नहीं';

  @override
  String get msWhenEndsOnDate => 'किसी तारीख को';

  @override
  String get msWhenEndsAfter => 'इतनी बार के बाद';

  @override
  String get msWhenEndDate => 'अंतिम तारीख';

  @override
  String get msWhenTimes => 'बार';

  @override
  String get msWhenLockedMonthly => 'हर महीने दोहराता है';

  @override
  String get msWhenLockedHint => 'EMI मासिक होती है';

  @override
  String get msWhenFirstEmi => 'पहली EMI';

  @override
  String get msWhenEmiDay => 'EMI की तारीख';

  @override
  String msWhenEmiDayValue(String ordinal) {
    return 'हर महीने की $ordinal तारीख';
  }

  @override
  String get msWhenNumberOfEmis => 'EMI की संख्या';

  @override
  String get msWhenLastEmi => 'आखिरी EMI';

  @override
  String get msWhenEveryUnitDay => 'हर दिन';

  @override
  String get msWhenEveryUnitWeek => 'हर हफ़्ते';

  @override
  String get msWhenEveryUnitMonth => 'हर महीने';

  @override
  String get msWhenEveryUnitYear => 'हर साल';

  @override
  String msWhenEveryNDays(String n) {
    return 'हर $n दिन';
  }

  @override
  String msWhenEveryNWeeks(String n) {
    return 'हर $n हफ़्ते';
  }

  @override
  String msWhenEveryNMonths(String n) {
    return 'हर $n महीने';
  }

  @override
  String msWhenEveryNYears(String n) {
    return 'हर $n साल';
  }

  @override
  String msWhenAnchorWeekday(String weekday) {
    return '$weekday को';
  }

  @override
  String msWhenAnchorDay(String ordinal) {
    return '$ordinal तारीख को';
  }

  @override
  String msWhenAnchorDate(String date) {
    return '$date को';
  }

  @override
  String msWhenSentence(
    String interval,
    String anchor,
    String start,
    String end,
  ) {
    return '$interval$anchor, $start से, $end.';
  }

  @override
  String get msWhenEndNever => 'कोई अंत नहीं';

  @override
  String msWhenEndUntil(String date) {
    return '$date तक';
  }

  @override
  String msWhenEndTimes(String n) {
    return '$n बार';
  }

  @override
  String msWhenEndEmis(String n) {
    return '$n EMI';
  }

  @override
  String msWhenOnceSentence(String date) {
    return '$date को.';
  }

  @override
  String msWhenLastOn(String date) {
    return 'आखिरी बार $date को';
  }

  @override
  String msWhenLastEmiOn(String date) {
    return 'आखिरी EMI $date';
  }

  @override
  String msWhenCountTotal(String n) {
    return 'कुल $n बार';
  }

  @override
  String get msWhenFlagNext => 'अगला';

  @override
  String get msWhenFlagToday => 'आज देय';

  @override
  String get msWhenFlagLastDay => 'आखिरी दिन';

  @override
  String get msWhenMonthEnd => 'छोटे महीनों में यह महीने के आखिरी दिन पड़ेगा.';

  @override
  String get msWhenErrEndBeforeStart =>
      'अंतिम तारीख शुरू की तारीख के बाद होनी चाहिए.';

  @override
  String get msWhenErrCount => '1 या उससे ज़्यादा डालें.';

  @override
  String get msWhenErrCountPreview => 'कितनी बार, यह डालें (1 या ज़्यादा).';

  @override
  String get msCalculated => 'गणना की गई';

  @override
  String get msViewDetails => 'विवरण देखें';

  @override
  String get msOpenInCalculator => 'कैलकुलेटर में खोलें';

  @override
  String get msAdvanced => 'उन्नत विकल्प';

  @override
  String get msAdvancedSubLoan =>
      'ब्याज का प्रकार, ऋण के आंकड़े, पहले से चालू, खर्च';

  @override
  String get msAlreadyRunning => 'पहले से चालू है?';

  @override
  String get msAlreadyRunningSubLoan => 'यह ऋण आज से पहले शुरू हुआ था';

  @override
  String get msAlreadyRunningSubInv => 'मैंने आज से पहले निवेश किया था';

  @override
  String get msOpeningNote => 'शुरुआती मान किसी भी खाते का बैलेंस नहीं बदलते.';

  @override
  String get msFromLoans => 'ऋण से';

  @override
  String get msFromInvestments => 'निवेश से';

  @override
  String msSource(String name) {
    return '$name से';
  }

  @override
  String msSourceRule(String name) {
    return '$name से · आवर्ती';
  }

  @override
  String msFilledFrom(String name) {
    return '$name से भरा गया';
  }

  @override
  String msFromCalculator(String calculator) {
    return '$calculator से';
  }

  @override
  String get msPaused => 'रुका हुआ';

  @override
  String get msEnded => 'खत्म';

  @override
  String get msClosed => 'बंद';

  @override
  String get msExample => 'उदाहरण';

  @override
  String get msBusy => 'प्रोसेस हो रहा है, थोड़ी देर में फिर कोशिश करें';

  @override
  String get msLoansTotalOutstanding => 'कुल बकाया';

  @override
  String get msLoansMonthlyEmis => 'मासिक EMI';

  @override
  String msLoansNextEmiLine(String date, String name, String amount) {
    return 'अगली EMI $date · $name · $amount';
  }

  @override
  String get msLoansActive => 'चालू';

  @override
  String msLoansRowSub(String amount, String date) {
    return '$amount EMI · अगली $date';
  }

  @override
  String get msLoansLeft => 'बाकी';

  @override
  String msLoansProgress(String paid, String total) {
    return '$total में से $paid EMI चुकाई';
  }

  @override
  String msLoansPaidCount(String paid) {
    return '$paid EMI चुकाई';
  }

  @override
  String get msLoansEmptyTitle => 'अभी कोई ऋण नहीं';

  @override
  String get msLoansEmptyBody =>
      'ऋण जोड़ें और उसकी EMI, बाकी रकम और चुकाया गया ब्याज देखें.';

  @override
  String get msLoansFab => 'ऋण जोड़ें';

  @override
  String get msLoansAdd => 'ऋण जोड़ें';

  @override
  String get msLoansEdit => 'ऋण संपादित करें';

  @override
  String get msLoansType => 'ऋण का प्रकार';

  @override
  String get msLoansName => 'ऋण का नाम';

  @override
  String get msLoansLender => 'ऋणदाता';

  @override
  String get msLoansEmiAmount => 'EMI राशि';

  @override
  String get msLoansPayFrom => 'किस खाते से';

  @override
  String get msLoansRecordEmis => 'EMI दर्ज करें';

  @override
  String get msLoansRecordAuto => 'अपने आप';

  @override
  String msLoansRecordAutoHelp(String account) {
    return 'EMI वाले दिन Kuber $account से EMI दर्ज करेगा.';
  }

  @override
  String get msLoansRecordManual => 'मैं खुद दर्ज करूंगा';

  @override
  String get msLoansSave => 'ऋण सहेजें';

  @override
  String get msLoansSaveChanges => 'बदलाव सहेजें';

  @override
  String get msLoansInterestType => 'ब्याज का प्रकार';

  @override
  String get msLoansReducing => 'घटता बैलेंस';

  @override
  String get msLoansReducingSub => 'ज़्यादातर बैंक ऋण';

  @override
  String get msLoansFlat => 'फ़्लैट दर';

  @override
  String get msLoansFlatSub => 'कई कार, पर्सनल और कंज़्यूमर ऋण';

  @override
  String get msLoansIo => 'पहले सिर्फ़ ब्याज की अवधि';

  @override
  String get msLoansIoSub => 'पहले प्री-EMI, फिर सामान्य EMI';

  @override
  String get msLoansIoMonths => 'सिर्फ़ ब्याज वाले महीने';

  @override
  String msLoansIoNotice(String io, String date, String emi, String n) {
    return '$date तक हर महीने $io, फिर $n महीने तक हर महीने $emi.';
  }

  @override
  String get msLoansNumbers => 'ऋण के आंकड़े';

  @override
  String get msLoansPrincipal => 'मूलधन';

  @override
  String get msLoansRate => 'ब्याज दर';

  @override
  String get msLoansTenure => 'अवधि';

  @override
  String get msLoansEmi => 'EMI';

  @override
  String get msLoansYears => 'साल';

  @override
  String get msLoansMonths => 'महीने';

  @override
  String get msLoansTotalPayable => 'कुल देय · वैकल्पिक';

  @override
  String get msLoansTotalPayableHint => 'दर की जगह इसका उपयोग करें';

  @override
  String msLoansOrderHelp(String a, String b, String c) {
    return 'भरने का क्रम: $a, $b, $c.';
  }

  @override
  String msLoansSwapHelp(String field, String other) {
    return 'आपने $field डाला, इसलिए $other (जो पहले भरा था) अब गणना से आएगा.';
  }

  @override
  String msLoansPreview(String emi, String month, String interest) {
    return 'EMI $emi · $month में खत्म · कुल ब्याज $interest';
  }

  @override
  String msLoansPreviewZero(String emi, String month) {
    return 'EMI $emi · $month में खत्म · कोई ब्याज नहीं';
  }

  @override
  String msLoansMismatchMore(String diff) {
    return 'आपकी EMI गणना से $diff ज़्यादा है. हम आपकी EMI इस्तेमाल करेंगे.';
  }

  @override
  String msLoansMismatchLess(String diff) {
    return 'आपकी EMI गणना से $diff कम है. हम आपकी EMI इस्तेमाल करेंगे.';
  }

  @override
  String get msLoansErrNeverEnds =>
      'यह EMI ब्याज भी पूरा नहीं करती, इसलिए ऋण कभी खत्म नहीं होगा.';

  @override
  String msLoansErrNeverEndsPreview(String interest) {
    return 'मासिक ब्याज $interest है. इससे ज़्यादा EMI डालें.';
  }

  @override
  String get msLoansErrTotalLow => 'यह मूलधन से कम है. आंकड़े जांचें.';

  @override
  String get msLoansRun1 => 'मुझे ऋण का मूल विवरण पता है';

  @override
  String get msLoansRun1Sub => 'Kuber हिसाब लगाएगा कि आपने कितना चुकाया';

  @override
  String get msLoansRun2 => 'मुझे आज का बकाया पता है';

  @override
  String get msLoansRun2Sub => 'बैंक स्टेटमेंट से';

  @override
  String get msLoansRun3 => 'सिर्फ़ EMI ट्रैक करें';

  @override
  String get msLoansRun3Sub => 'मूलधन और ब्याज का बंटवारा नहीं';

  @override
  String get msLoansEmisPaid => 'चुकाई गई EMI';

  @override
  String get msLoansPrincipalPaid => 'चुकाया मूलधन';

  @override
  String get msLoansInterestPaid => 'चुकाया ब्याज';

  @override
  String get msLoansOutstandingToday => 'आज का बकाया';

  @override
  String msLoansRun1Help(String date) {
    return 'ऋण के आंकड़ों और आपकी पहली EMI ($date) से निकाला गया. बदलने के लिए किसी भी मान पर टैप करें.';
  }

  @override
  String msLoansAdjustment(String diff) {
    return 'हम आपका आंकड़ा इस्तेमाल करेंगे और अंतर को समायोजन के रूप में जोड़ेंगे: $diff.';
  }

  @override
  String get msLoansEmisLeft => 'बाकी EMI';

  @override
  String msLoansEmisLeftValue(String n, String month) {
    return '$n · आखिरी $month में';
  }

  @override
  String get msLoansPastTotals => 'पिछले कुल · वैकल्पिक';

  @override
  String get msLoansPastTotalsSub => 'चुकाया मूलधन और ब्याज';

  @override
  String msLoansRun3Notice(String emi, String ordinal) {
    return 'Kuber हर महीने की $ordinal तारीख को $emi की EMI दर्ज करेगा. ऋण के आंकड़े जोड़ने तक आपको मूलधन, ब्याज या बकाया नहीं दिखेगा.';
  }

  @override
  String get msLoansSpending => 'खर्च';

  @override
  String get msLoansOnlyInterest => 'सिर्फ़ ब्याज को खर्च गिनें';

  @override
  String get msLoansOnlyInterestHelp =>
      'मूलधन को इस ऋण में ट्रांसफ़र गिना जाता है. आपके बैंक बैलेंस से फिर भी पूरी EMI घटती है.';

  @override
  String get msLoansFutureOnly =>
      'यह सिर्फ़ आगे की EMI पर लागू होगा. पहले दर्ज EMI वैसे ही गिनी रहेंगी.';

  @override
  String get msLoansOutstanding => 'बकाया';

  @override
  String msLoansEndsOn(String month) {
    return '$month में खत्म';
  }

  @override
  String msLoansNextEmi(String date) {
    return 'अगली EMI · $date';
  }

  @override
  String get msLoansSplit => 'EMI का बंटवारा';

  @override
  String get msLoansPrincipalL => 'मूलधन';

  @override
  String get msLoansInterestL => 'ब्याज';

  @override
  String get msLoansTotalInterest => 'कुल ब्याज';

  @override
  String get msLoansRecordExtra => 'अतिरिक्त भुगतान दर्ज करें';

  @override
  String get msLoansChangeRate => 'ब्याज दर बदलें';

  @override
  String get msLoansCloseLoan => 'ऋण बंद करें';

  @override
  String get msLoansOutstandingTab => 'बकाया';

  @override
  String get msLoansSplitTab => 'मूलधन बनाम ब्याज';

  @override
  String get msLoansMonth => 'महीना';

  @override
  String get msLoansYear => 'साल';

  @override
  String get msLoansBeforeKuber => 'Kuber से पहले';

  @override
  String get msLoansNext => 'अगली';

  @override
  String msLoansRowSplit(String principal, String interest) {
    return 'मू $principal · ब्या $interest';
  }

  @override
  String msLoansRowBal(String balance) {
    return 'बाकी $balance';
  }

  @override
  String get msLoansInterestOnly => 'सिर्फ़ ब्याज';

  @override
  String msLoansEventExtra(String amount, String date) {
    return 'अतिरिक्त भुगतान $amount · $date';
  }

  @override
  String msLoansEventExtraSubTenure(String balance) {
    return 'अवधि घटाएं · बाद में बकाया $balance';
  }

  @override
  String msLoansEventExtraSubEmi(String balance) {
    return 'EMI घटाएं · बाद में बकाया $balance';
  }

  @override
  String msLoansEventRate(String oldRate, String newRate, String date) {
    return 'दर $oldRate → $newRate · $date से';
  }

  @override
  String msLoansEventRateSubTenure(String emi) {
    return 'अवधि बदलें · EMI $emi ही रहेगी';
  }

  @override
  String msLoansEventRateSubEmi(String emi) {
    return 'EMI बदलें · नई EMI $emi';
  }

  @override
  String msLoansEventCharge(String amount, String date) {
    return 'शुल्क $amount · $date';
  }

  @override
  String msLoansEventRegular(String date) {
    return 'सामान्य EMI शुरू · $date';
  }

  @override
  String msLoansYearSub(String n, String paid) {
    return '$n EMI · $paid चुकाई';
  }

  @override
  String get msLoansYearEnd => 'साल के अंत में बकाया';

  @override
  String msLoansChartNote(String year, String amount) {
    return '$year में गिरावट आपके $amount के अतिरिक्त भुगतान की वजह से है.';
  }

  @override
  String msLoansIoBanner(String month, String io, String emi, String date) {
    return '$month तक सिर्फ़ ब्याज: हर महीने $io. $emi की सामान्य EMI $date से शुरू.';
  }

  @override
  String get msLoansExtraTitle => 'अतिरिक्त भुगतान';

  @override
  String get msLoansExtraQ => 'क्या यह मूलधन में जाएगा?';

  @override
  String get msLoansExtraYes => 'हां';

  @override
  String get msLoansExtraNo => 'नहीं, यह फ़ीस या शुल्क है';

  @override
  String get msLoansReduceTenure => 'अवधि घटाएं';

  @override
  String get msLoansReduceTenureSub => 'वही EMI, ऋण जल्दी खत्म';

  @override
  String get msLoansReduceEmi => 'EMI घटाएं';

  @override
  String get msLoansReduceEmiSub => 'वही अंतिम तारीख, कम EMI';

  @override
  String get msLoansSavesMore => 'ज़्यादा ब्याज बचाता है';

  @override
  String msLoansExtraPreviewTenure(String amount, String n) {
    return '$amount ब्याज की बचत · $n महीने पहले खत्म';
  }

  @override
  String msLoansExtraPreviewEmi(String amount, String emi) {
    return '$amount ब्याज की बचत · EMI $emi हो जाएगी';
  }

  @override
  String get msLoansPrepayCharge => 'प्रीपेमेंट शुल्क · वैकल्पिक';

  @override
  String get msLoansPrepayChargeHint => 'राशि या %';

  @override
  String msLoansFeeNotice(String outstanding) {
    return 'ऋण शुल्क में खर्च के रूप में दर्ज. आपका बकाया $outstanding ही रहेगा.';
  }

  @override
  String get msLoansLoanCharges => 'ऋण शुल्क';

  @override
  String get msLoansNoNumbersPreview =>
      'इससे कितनी बचत होगी, यह देखने के लिए ऋण के आंकड़े जोड़ें.';

  @override
  String get msLoansNewRate => 'नई दर';

  @override
  String get msLoansEffectiveFrom => 'कब से लागू';

  @override
  String get msLoansThen => 'फिर';

  @override
  String get msLoansAdjustEmi => 'EMI बदलें';

  @override
  String get msLoansAdjustTenure => 'अवधि बदलें';

  @override
  String msLoansRatePreviewEmi(String emi, String date) {
    return '$date से नई EMI $emi';
  }

  @override
  String msLoansRatePreviewEmiSub(String month, String amount) {
    return 'पहले की तरह $month में खत्म · $amount ब्याज की बचत';
  }

  @override
  String msLoansRatePreviewTenure(String emi, String month) {
    return 'EMI $emi ही रहेगी · $month में खत्म';
  }

  @override
  String msLoansRatePreviewTenureSub(String n, String amount) {
    return '$n महीने पहले · $amount ब्याज की बचत';
  }

  @override
  String msLoansRatePreviewTenureSubLater(String n, String amount) {
    return '$n महीने बाद · $amount ज़्यादा ब्याज';
  }

  @override
  String get msLoansFloatingHelp =>
      'फ़्लोटिंग दर वाले ऋण ऋणदाता के बेंचमार्क के साथ बदलते हैं. हर बदलाव यहां दर्ज करें.';

  @override
  String msLoansPaidOff(String name) {
    return '$name पूरा चुका दिया गया';
  }

  @override
  String msLoansCloseTitle(String name) {
    return '$name बंद करें?';
  }

  @override
  String get msLoansCloseBody =>
      'यह बंद में चला जाएगा. इसकी EMI रुक जाएंगी और इतिहास बना रहेगा.';

  @override
  String msLoansExtraName(String name) {
    return 'अतिरिक्त भुगतान · $name';
  }

  @override
  String msLoansChargeName(String name) {
    return 'ऋण शुल्क · $name';
  }

  @override
  String get msLoansSaved => 'ऋण सहेजा गया';

  @override
  String get msLoansRateSaved => 'दर में बदलाव सहेजा गया';

  @override
  String get msLoansExtraSaved => 'अतिरिक्त भुगतान दर्ज हुआ';

  @override
  String get msInvPortfolio => 'पोर्टफ़ोलियो मूल्य';

  @override
  String get msInvInvested => 'निवेश किया';

  @override
  String get msInvGain => 'लाभ';

  @override
  String get msInvXirr => 'XIRR';

  @override
  String msInvOverall(String pct) {
    return 'कुल $pct';
  }

  @override
  String get msInvUpdateValues => 'मूल्य अपडेट करें';

  @override
  String get msInvGroupMutualFunds => 'म्यूचुअल फ़ंड';

  @override
  String get msInvGroupStocks => 'शेयर';

  @override
  String get msInvGroupGold => 'सोना';

  @override
  String get msInvGroupCrypto => 'क्रिप्टो';

  @override
  String get msInvGroupFixed => 'तय रिटर्न';

  @override
  String get msInvGroupOther => 'प्रॉपर्टी और अन्य';

  @override
  String msInvStale(String n) {
    return '$n दिन पहले अपडेट हुआ';
  }

  @override
  String msInvUpdatedOn(String month) {
    return '$month में अपडेट हुआ';
  }

  @override
  String get msInvEmptyTitle => 'अभी कोई निवेश नहीं';

  @override
  String get msInvEmptyBody =>
      'कोई फ़ंड, शेयर, FD या अपनी कोई भी चीज़ जोड़ें. Kuber दिखाएगा कि उसकी कीमत कितनी है और कितना लाभ हुआ.';

  @override
  String get msInvFab => 'निवेश जोड़ें';

  @override
  String get msInvAdd => 'निवेश जोड़ें';

  @override
  String get msInvEdit => 'निवेश संपादित करें';

  @override
  String get msInvSave => 'निवेश सहेजें';

  @override
  String get msInvPickIntro =>
      'यह किस तरह का निवेश है? फ़ॉर्म इसके मूल्य बदलने के तरीके के हिसाब से बदलेगा.';

  @override
  String get msInvPickMarket => 'मूल्य बाज़ार के साथ बदलता है';

  @override
  String get msInvPickMarketSub => 'आप समय-समय पर मूल्य अपडेट करते हैं';

  @override
  String get msInvPickFixed => 'तय रिटर्न';

  @override
  String get msInvPickFixedSub => 'Kuber आपके लिए मूल्य निकालता है';

  @override
  String get msInvPickOther => 'अन्य';

  @override
  String get msInvPickOtherSub => 'आप मूल्य कभी-कभार अपडेट करते हैं';

  @override
  String get msInvTypeMutualFund => 'म्यूचुअल फ़ंड';

  @override
  String get msInvTypeStocks => 'शेयर';

  @override
  String get msInvTypeEtf => 'ETF';

  @override
  String get msInvTypeGold => 'सोना';

  @override
  String get msInvTypeCrypto => 'क्रिप्टो';

  @override
  String get msInvTypeFd => 'फ़िक्स्ड डिपॉज़िट';

  @override
  String get msInvTypeRd => 'रेकरिंग डिपॉज़िट';

  @override
  String get msInvTypePpf => 'PPF';

  @override
  String get msInvTypeBonds => 'बॉन्ड';

  @override
  String get msInvTypeProperty => 'प्रॉपर्टी';

  @override
  String get msInvTypeCollectibles => 'संग्रहणीय वस्तुएं';

  @override
  String get msInvTypeCustom => 'कस्टम';

  @override
  String get msInvName => 'नाम';

  @override
  String get msInvHow => 'आप कैसे निवेश करते हैं?';

  @override
  String get msInvOneTime => 'एक बार';

  @override
  String get msInvSip => 'SIP';

  @override
  String get msInvAmountInvested => 'निवेश की गई राशि';

  @override
  String get msInvCurrentValue => 'वर्तमान मूल्य';

  @override
  String get msInvUnits => 'यूनिट · वैकल्पिक';

  @override
  String get msInvUnitsHint => 'जैसे 612.4';

  @override
  String get msInvSipAmount => 'SIP राशि';

  @override
  String get msInvFromAccount => 'किस खाते से';

  @override
  String get msInvStepUp => 'सालाना स्टेप-अप';

  @override
  String get msInvStepUpSwitch => 'हर साल बढ़ाएं';

  @override
  String get msInvStepUpField => 'स्टेप-अप';

  @override
  String msInvStepUpNotice(
    String a,
    String b,
    String date1,
    String c,
    String date2,
  ) {
    return 'अभी $a, $date1 से $b, $date2 से $c.';
  }

  @override
  String get msInvPrincipal => 'मूलधन';

  @override
  String get msInvInstallment => 'किस्त';

  @override
  String get msInvTerms => 'शर्तें';

  @override
  String get msInvRate => 'ब्याज दर';

  @override
  String get msInvStartDate => 'शुरू की तारीख';

  @override
  String get msInvTenure => 'अवधि';

  @override
  String get msInvCompounding => 'चक्रवृद्धि';

  @override
  String get msInvCompMonthly => 'मासिक';

  @override
  String get msInvCompQuarterly => 'तिमाही';

  @override
  String get msInvCompHalfYearly => 'छमाही';

  @override
  String get msInvCompYearly => 'सालाना';

  @override
  String get msInvPayout => 'भुगतान का प्रकार';

  @override
  String get msInvPayCumulative => 'संचयी';

  @override
  String get msInvPayMonthly => 'मासिक';

  @override
  String get msInvPayQuarterly => 'तिमाही';

  @override
  String get msInvPayYearly => 'सालाना';

  @override
  String get msInvAtMaturity => 'परिपक्वता पर';

  @override
  String msInvMaturityLine(String date, String amount) {
    return '$date को · ब्याज $amount';
  }

  @override
  String msInvMaturityLineRd(String date, String amount) {
    return '$date को · आप $amount जमा करेंगे';
  }

  @override
  String get msInvAutoValue =>
      'Kuber हर दिन मूल्य निकालता है. आपको इसे कभी अपडेट नहीं करना पड़ेगा.';

  @override
  String get msInvInvestedSoFar => 'अब तक निवेश';

  @override
  String get msInvUnrealized => 'अप्राप्त';

  @override
  String get msInvRealized => 'प्राप्त लाभ';

  @override
  String get msInvWithdrawn => 'निकाला गया';

  @override
  String get msInvLastUpdated => 'पिछला अपडेट';

  @override
  String msInvSipLine(String amount, String ordinal) {
    return '$ordinal तारीख को $amount';
  }

  @override
  String msInvSipLineStep(String amount, String ordinal, String pct) {
    return '$ordinal तारीख को $amount · हर साल +$pct';
  }

  @override
  String get msInvUpdateValue => 'मूल्य अपडेट करें';

  @override
  String get msInvAddMoney => 'पैसे जोड़ें';

  @override
  String get msInvWithdraw => 'निकालें';

  @override
  String get msInvValueToday => 'आज का मूल्य';

  @override
  String msInvMatures(String date) {
    return '$date को परिपक्व';
  }

  @override
  String get msInvWithdrawEarly => 'जल्दी निकालें';

  @override
  String get msInvLegendValue => 'वर्तमान मूल्य';

  @override
  String get msInvLegendInvested => 'निवेश की गई राशि';

  @override
  String get msInvLegendGain => 'लाभ';

  @override
  String get msInvActivity => 'गतिविधि';

  @override
  String get msInvActValue => 'मूल्य अपडेट हुआ';

  @override
  String get msInvActSip => 'SIP किस्त';

  @override
  String get msInvActTopUp => 'टॉप-अप';

  @override
  String get msInvActWithdrawal => 'निकासी';

  @override
  String get msInvActOpening => 'शुरुआती मूल्य';

  @override
  String get msInvActInterest => 'ब्याज जुड़ा';

  @override
  String get msInvActOpened => 'डिपॉज़िट खुला';

  @override
  String get msInvTransaction => 'लेनदेन';

  @override
  String get msInvAddPast => 'किसी पिछली तारीख का मूल्य जोड़ें';

  @override
  String get msInvAddPastTitle => 'पिछला मूल्य जोड़ें';

  @override
  String get msInvValueOnDate => 'उस तारीख का मूल्य';

  @override
  String get msInvPastHelp =>
      'पिछले मूल्य चार्ट भरते हैं. ये वर्तमान मूल्य या किसी बैलेंस को नहीं बदलते.';

  @override
  String get msInvInterestLocked =>
      'ब्याज की एंट्री गणना से बनती हैं और संपादित नहीं हो सकतीं.';

  @override
  String msInvUpdSub(String n) {
    return '$n होल्डिंग · लगभग 30 सेकंड';
  }

  @override
  String get msInvUpdHelp =>
      'फ़िक्स्ड डिपॉज़िट और PPF अपने आप अपडेट होते हैं, इसलिए यहां नहीं हैं.';

  @override
  String get msInvNewValue => 'नया मूल्य';

  @override
  String msInvSaveN(String n) {
    return '$n मूल्य सहेजें';
  }

  @override
  String get msInvSaveEmpty => 'सहेजें';

  @override
  String msInvSaved(String n, String amount) {
    return '$n मूल्य अपडेट हुए. पोर्टफ़ोलियो $amount.';
  }

  @override
  String get msInvWithdrawAll => 'सब निकालें';

  @override
  String msInvValueLine(String amount) {
    return 'मूल्य $amount';
  }

  @override
  String get msInvRedeemed => 'निकाली गई राशि';

  @override
  String get msInvExitLoad => 'एग्ज़िट लोड · वैकल्पिक';

  @override
  String get msInvTax => 'टैक्स · वैकल्पिक';

  @override
  String get msInvReceived => 'मिली राशि';

  @override
  String get msInvToAccount => 'किस खाते में';

  @override
  String get msInvDate => 'तारीख';

  @override
  String get msInvAfter => 'इस निकासी के बाद';

  @override
  String msInvCloseTitle(String name) {
    return '$name बंद करें?';
  }

  @override
  String msInvCloseBody(String amount) {
    return 'आपको $amount मिले. देखें इसका प्रदर्शन कैसा रहा.';
  }

  @override
  String get msInvCloseInvested => 'निवेश किया';

  @override
  String get msInvCloseReceived => 'मिला';

  @override
  String get msInvCloseReturn => 'अंतिम रिटर्न';

  @override
  String get msInvCloseXirr => 'XIRR';

  @override
  String get msInvCloseHeld => 'अवधि';

  @override
  String msInvHeldValue(String n) {
    return '$n महीने';
  }

  @override
  String get msInvCloseHelp =>
      'यह बंद में चला जाएगा. आप इसे खोलकर इसका इतिहास देख सकते हैं.';

  @override
  String get msInvCloseCta => 'होल्डिंग बंद करें';

  @override
  String get msInvBack => 'वापस';

  @override
  String get msInvPenalty => 'पेनल्टी दर';

  @override
  String get msInvPenaltySupport =>
      'परिपक्वता से पहले निकालने पर आपके बैंक की पेनल्टी';

  @override
  String get msInvRateAfterPenalty => 'पेनल्टी के बाद दर';

  @override
  String get msInvInterestEarned => 'कमाया ब्याज';

  @override
  String get msInvLessThanToday => 'आज के मूल्य से कम';

  @override
  String get msInvWithdrawClose => 'निकालें और बंद करें';

  @override
  String msInvMatured(String amount, String account) {
    return 'आपकी FD परिपक्व हुई: $amount. इसे $account में ले जाएं?';
  }

  @override
  String msInvMaturedSub(String name, String date) {
    return '$name · $date को परिपक्व';
  }

  @override
  String get msInvRenew => 'रिन्यू करें';

  @override
  String msInvMove(String account) {
    return '$account में ले जाएं';
  }

  @override
  String msInvNotifTitle(String amount) {
    return 'आपकी FD परिपक्व हुई: $amount';
  }

  @override
  String msInvNotifBody(String account) {
    return 'इसे $account में ले जाएं?';
  }

  @override
  String get msInvNotifLater => 'अभी नहीं';

  @override
  String msInvWithdrawName(String name) {
    return 'निकासी · $name';
  }

  @override
  String msInvMaturityName(String name) {
    return 'परिपक्वता · $name';
  }

  @override
  String msInvTopUpName(String name) {
    return 'टॉप-अप · $name';
  }

  @override
  String get msInvValuesUpdated => 'मूल्य अपडेट हुआ';

  @override
  String msInvClosedSnack(String name) {
    return '$name बंद में चला गया';
  }

  @override
  String get msRecEveryMonth => 'हर महीने';

  @override
  String get msRecOut => 'खर्च';

  @override
  String get msRecIn => 'आय';

  @override
  String get msRecBills => 'बिल और सब्सक्रिप्शन';

  @override
  String get msRecEmis => 'EMI';

  @override
  String get msRecSips => 'SIP';

  @override
  String get msRecIncome => 'आय';

  @override
  String get msRecActive => 'चालू';

  @override
  String get msRecPaused => 'रुके हुए';

  @override
  String get msRecProcessed => 'हाल में प्रोसेस हुए';

  @override
  String get msRecEnded => 'खत्म';

  @override
  String msRecRowSub(String interval, String date) {
    return '$interval · अगला $date';
  }

  @override
  String msRecNextOnly(String date) {
    return 'अगला $date';
  }

  @override
  String msRecDue(String interval, String account) {
    return '$interval · आज देय · $account';
  }

  @override
  String msRecPausedSince(String interval, String month) {
    return '$interval · $month से रुका';
  }

  @override
  String get msRecViewHistory => 'इतिहास में देखें';

  @override
  String get msRecEmptyTitle => 'अभी कुछ दोहराया नहीं जाता';

  @override
  String get msRecEmptyBody =>
      'किराया, बिल, सब्सक्रिप्शन या दोहराने वाली आय जोड़ें. ऋण की EMI और SIP यहां अपने आप दिखेंगी.';

  @override
  String get msRecFab => 'आवर्ती जोड़ें';

  @override
  String get msRecNew => 'नया आवर्ती';

  @override
  String get msRecEdit => 'आवर्ती संपादित करें';

  @override
  String get msRecExpense => 'खर्च';

  @override
  String get msRecIncomeType => 'आय';

  @override
  String get msRecAmount => 'राशि';

  @override
  String get msRecName => 'नाम';

  @override
  String get msRecCategory => 'श्रेणी';

  @override
  String get msRecAccount => 'खाता';

  @override
  String msRecSkipNext(String date) {
    return 'अगला छोड़ें · $date';
  }

  @override
  String get msRecSkipNextShort => 'अगला छोड़ें';

  @override
  String get msRecPause => 'रोकें';

  @override
  String get msRecResume => 'फिर शुरू करें';

  @override
  String get msRecSave => 'आवर्ती सहेजें';

  @override
  String get msRecSaveChanges => 'बदलाव सहेजें';

  @override
  String get msRecFutureTitle => 'बदलाव सिर्फ़ आगे के लिए लागू करें?';

  @override
  String msRecFutureBody(String name, String n) {
    return '$name $n बार चल चुका है. वे लेनदेन वैसे ही रहेंगे. नई राशि और शेड्यूल अगली बार से शुरू होंगे.';
  }

  @override
  String get msRecFutureCta => 'आगे के लिए लागू करें';

  @override
  String msRecSkipped(String date, String date2) {
    return '$date छोड़ा गया. अगला $date2 को.';
  }

  @override
  String msRecSkippedEnd(String date) {
    return '$date छोड़ा गया.';
  }

  @override
  String get msRecUsually => 'आमतौर पर';

  @override
  String get msRecLast12 => 'पिछले 12 महीने';

  @override
  String get msRecMonthlyAvg => 'मासिक औसत';

  @override
  String get msRecProcessedKv => 'प्रोसेस हुए';

  @override
  String msRecProcessedN(String n) {
    return '$n बार';
  }

  @override
  String get msRecMonthlyTotal => 'मासिक कुल';

  @override
  String msRecAvgCaption(String amount) {
    return 'पिछले 12 महीने · औसत $amount';
  }

  @override
  String get msRecSkippedRow => 'छोड़ा गया';

  @override
  String get msRecRange12 => '12 महीने';

  @override
  String get msRecRangeAll => 'सभी';

  @override
  String msRecDeleteTitle(String name) {
    return '$name हटाएं?';
  }

  @override
  String get msRecDeleteBody =>
      'यह दोहराना बंद कर देगा. पहले जोड़े गए लेनदेन इतिहास में रहेंगे.';

  @override
  String msRecPausedSnack(String name) {
    return '$name रोका गया';
  }

  @override
  String msRecResumedSnack(String name, String date) {
    return '$name फिर शुरू हुआ. अगला $date को.';
  }

  @override
  String get msRecSaved => 'आवर्ती सहेजा गया';

  @override
  String get msCalcSave => 'सहेजें';

  @override
  String get msCalcAddLoan => 'ऋण के रूप में जोड़ें';

  @override
  String get msCalcStartSip => 'यह SIP शुरू करें';

  @override
  String get msCalcAddFd => 'यह FD जोड़ें';

  @override
  String get msCalcAddRd => 'यह RD जोड़ें';

  @override
  String get msCalcAddInvestments => 'निवेश में जोड़ें';

  @override
  String get msCalcEmi => 'EMI कैलकुलेटर';

  @override
  String get msCalcPrepay => 'ऋण प्रीपेमेंट';

  @override
  String get msCalcSipAmount => 'SIP राशि';

  @override
  String get msCalcGoal => 'लक्ष्य योजना';

  @override
  String get msCalcReturns => 'निवेश रिटर्न';

  @override
  String get msCalcInflation => 'महंगाई';

  @override
  String get msCalcFdRd => 'FD / RD';

  @override
  String get msCalcPpf => 'PPF कैलकुलेटर';

  @override
  String get msTxnSourceAuto => 'अपने आप दर्ज हुआ';

  @override
  String get msTxnSourceSip => 'SIP किस्त';

  @override
  String get msTxnSourceLabel => 'स्रोत';

  @override
  String get msTxnSplit => 'EMI का बंटवारा';

  @override
  String get msTxnDeletedLoan => 'हटाए गए ऋण से';

  @override
  String get msTxnDeletedInvestment => 'हटाए गए निवेश से';

  @override
  String get msTxnDeletedRule => 'हटाए गए आवर्ती नियम से';

  @override
  String bgStepProcessing(String n) {
    return '$n आवर्ती लेनदेन जोड़े जा रहे हैं…';
  }

  @override
  String get bgStepProcessingOne => '1 आवर्ती लेनदेन जोड़ा जा रहा है…';

  @override
  String get bgStepMaturity => 'डिपॉज़िट जांचे जा रहे हैं…';

  @override
  String get bgStepBackup => 'बैकअप हो रहा है…';

  @override
  String get bgStepStarting => 'अपडेट किया जा रहा है…';

  @override
  String get bgContinues => 'बैकग्राउंड में जारी रहेगा';

  @override
  String bgResultRecurring(String n) {
    return '$n आवर्ती जोड़े गए';
  }

  @override
  String get bgResultRecurringOne => '1 आवर्ती जोड़ा गया';

  @override
  String get bgResultBackup => 'बैकअप हो गया';

  @override
  String bgResultMatured(String n) {
    return '$n डिपॉज़िट परिपक्व हुए';
  }

  @override
  String get bgFailBackup => 'बैकअप नहीं हो सका';

  @override
  String bgFailRecurring(String n) {
    return '$n आवर्ती लेनदेन नहीं जोड़े जा सके';
  }

  @override
  String get bgFailRecurringOne => '1 आवर्ती लेनदेन नहीं जोड़ा जा सका';

  @override
  String get bgRetry => 'फिर कोशिश करें';

  @override
  String get bgView => 'देखें';

  @override
  String get bgChannelName => 'बैकग्राउंड काम';

  @override
  String get bgChannelDesc =>
      'बैकग्राउंड में जोड़े गए आवर्ती लेनदेन, EMI, SIP और बैकअप';

  @override
  String get bgNotifTitle => 'Kuber अपडेट हो रहा है';

  @override
  String get bgNotifFailedTitle => 'बैकग्राउंड का एक काम नहीं हो सका';

  @override
  String get numFormatAutomatic => 'अपने आप';

  @override
  String get numFormatAutomaticSub =>
      'रुपये के लिए लाख, बाकी मुद्राओं के लिए सामान्य';

  @override
  String get showCurrencyCode => 'चिह्न की जगह मुद्रा कोड दिखाएं';

  @override
  String get showCurrencyCodeSub =>
      'तब काम का जब मुद्राओं का चिह्न एक जैसा हो, जैसे C\$ और A\$';

  @override
  String get currencySuggested => 'सुझाव';

  @override
  String get currencyAll => 'सभी मुद्राएं';

  @override
  String get currencySearchHint => 'नाम, कोड या देश से खोजें';

  @override
  String get currencyNoMatch => 'कोई मुद्रा नहीं मिली';

  @override
  String converterUnavailable(String code) {
    return '$code कन्वर्टर में नहीं है. इसकी दरें यूरोपियन सेंट्रल बैंक की सूची से आती हैं, जिसमें यह शामिल नहीं है.';
  }

  @override
  String get msInfoReducingTitle => 'घटता बैलेंस';

  @override
  String get msInfoReducingLine =>
      'ज़्यादातर बैंक ऋण. ब्याज सिर्फ़ बाकी रकम पर लगता है, इसलिए हर EMI पिछली से थोड़ा ज़्यादा मूलधन चुकाती है.';

  @override
  String msInfoReducingEx(String p, String r, String y, String emi) {
    return '$p पर $r, $y साल के लिए, EMI $emi होगी.';
  }

  @override
  String get msInfoReducingRow1 => 'पहले महीने का ब्याज';

  @override
  String get msInfoReducingRow2 => 'पहले महीने का मूलधन';

  @override
  String get msInfoReducingAfter => 'आखिर तक लगभग पूरी EMI मूलधन होती है.';

  @override
  String get msInfoFlatTitle => 'फ़्लैट दर';

  @override
  String get msInfoFlatLine =>
      'कई कार, पर्सनल और कंज़्यूमर ऋण. पूरी अवधि में मूल रकम पर ब्याज लगता है, भले ही आप चुकाते जाएं.';

  @override
  String msInfoFlatEx(String p, String r, String y) {
    return '$p पर $r फ़्लैट, $y साल के लिए.';
  }

  @override
  String get msInfoFlatRow1 => 'हर साल ब्याज';

  @override
  String get msInfoFlatRow2 => 'कुल ब्याज';

  @override
  String get msInfoFlatRow3 => 'EMI';

  @override
  String msInfoFlatAfter(String r, String amount) {
    return '$r घटते बैलेंस पर यही ऋण $amount ब्याज का होता.';
  }

  @override
  String get msInfoIoTitle => 'पहले सिर्फ़ ब्याज की अवधि के साथ';

  @override
  String get msInfoIoLine =>
      'इसे प्री-EMI भी कहते हैं. शुरू के कुछ महीने आप सिर्फ़ ब्याज देते हैं. उसके बाद सामान्य EMI शुरू होती है.';

  @override
  String msInfoIoEx(String p, String r, String n) {
    return '$p पर $r, $n महीने सिर्फ़ ब्याज के साथ.';
  }

  @override
  String msInfoIoRow1(String n) {
    return 'महीने 1 से $n';
  }

  @override
  String msInfoIoRow2(String n) {
    return 'फिर, $n महीने तक';
  }

  @override
  String msInfoIoRowValue(String amount) {
    return 'हर महीने $amount';
  }

  @override
  String get msInfoIoAfter =>
      'सिर्फ़ ब्याज वाले महीनों में बकाया कम नहीं होता.';

  @override
  String get msInfoCalculatedTitle => 'गणना वाले फ़ील्ड';

  @override
  String get msInfoCalculatedLine =>
      'मूलधन, दर, अवधि और EMI में से कोई 3 भरें. Kuber चौथा निकालकर उसे \"गणना की गई\" से चिह्नित करेगा.';

  @override
  String get msInfoCalculatedAfter =>
      'अपना आंकड़ा इस्तेमाल करने के लिए गणना वाले फ़ील्ड में लिखें. तब जो फ़ील्ड आपने सबसे पहले भरा था, वह गणना से आएगा.';

  @override
  String get msInfoMismatchTitle => 'आपकी EMI अलग क्यों है';

  @override
  String get msInfoMismatchLine =>
      'बैंक अक्सर EMI को राउंड करते हैं, उसमें ऋण बीमा जोड़ते हैं या पहली EMI से पहले के दिनों का ब्याज लेते हैं. Kuber हमेशा आपकी डाली EMI इस्तेमाल करता है.';

  @override
  String get msInfoMismatchRow1 => 'गणना की गई EMI';

  @override
  String get msInfoMismatchRow2 => 'आपकी EMI';

  @override
  String get msInfoMismatchRow3 => 'अंतर';

  @override
  String get msInfoRun1Title => 'मुझे ऋण का मूल विवरण पता है';

  @override
  String get msInfoRun1Line =>
      'ऋण वैसे ही डालें जैसे वह मंज़ूर हुआ था. Kuber आज तक आपके सारे भुगतान का हिसाब लगाएगा.';

  @override
  String get msInfoRun2Title => 'मुझे आज का बकाया पता है';

  @override
  String get msInfoRun2Line =>
      'अपने ताज़ा बैंक स्टेटमेंट से बकाया रकम डालें. Kuber निकालेगा कि कितनी EMI बाकी हैं.';

  @override
  String get msInfoRun2After =>
      'पिछले कुल वैकल्पिक हैं. पूरे समय का ब्याज देखना हो तो इन्हें जोड़ें.';

  @override
  String get msInfoRun3Title => 'सिर्फ़ EMI ट्रैक करें';

  @override
  String get msInfoRun3Line =>
      'Kuber हर EMI उसके दिन दर्ज करता है, मूलधन और ब्याज में बांटे बिना. ऋण के आंकड़े बाद में जोड़ सकते हैं.';

  @override
  String get msInfoAdjustmentTitle => 'समायोजन';

  @override
  String get msInfoAdjustmentLine =>
      'जब आपका आंकड़ा Kuber से अलग हो, तो Kuber आपका आंकड़ा रखता है और अंतर को ऋण पर शुरुआती समायोजन के रूप में दर्ज करता है.';

  @override
  String get msInfoAdjustmentRow1 => 'Kuber की गणना';

  @override
  String get msInfoAdjustmentRow2 => 'आपने डाला';

  @override
  String get msInfoAdjustmentAfter =>
      'समायोजन सिर्फ़ ऋण को बदलता है. किसी खाते का बैलेंस नहीं बदलता.';

  @override
  String get msInfoInterestOnlyTitle => 'सिर्फ़ ब्याज को खर्च गिनें';

  @override
  String get msInfoInterestOnlyLine =>
      'Analytics और बजट में हर EMI का सिर्फ़ ब्याज वाला हिस्सा खर्च गिना जाता है. मूलधन को इस ऋण में ट्रांसफ़र गिना जाता है.';

  @override
  String get msInfoInterestOnlyRow1 => 'ब्याज, खर्च के रूप में';

  @override
  String get msInfoInterestOnlyRow2 => 'मूलधन, ट्रांसफ़र के रूप में';

  @override
  String get msInfoInterestOnlyAfter =>
      'दोनों तरह से आपके बैंक बैलेंस से पूरी EMI घटती है. यह बदलाव सिर्फ़ आगे की EMI पर लागू होता है.';

  @override
  String get msInfoTenureEmiTitle => 'अवधि घटाएं या EMI घटाएं';

  @override
  String get msInfoTenureEmiLine =>
      'अवधि घटाने पर EMI वही रहती है और ऋण जल्दी खत्म होता है. EMI घटाने पर अंतिम तारीख वही रहती है और हर EMI कम हो जाती है. अवधि घटाने से ज़्यादा ब्याज बचता है.';

  @override
  String get msInfoPrepayChargeTitle => 'प्रीपेमेंट शुल्क';

  @override
  String get msInfoPrepayChargeLine =>
      'कुछ ऋणदाता अतिरिक्त भुगतान पर फ़ीस लेते हैं. Kuber इसे खर्च के रूप में दर्ज करता है. इससे बकाया कम नहीं होता. फ़्लोटिंग दर वाले होम लोन पर आमतौर पर यह नहीं लगता.';

  @override
  String get msInfoPrepayRow1 => 'मूलधन में जाता है';

  @override
  String get msInfoPrepayRow2 => 'शुल्क, खर्च के रूप में दर्ज';

  @override
  String get msInfoPrepayRow3 => 'आपके खाते से जाता है';

  @override
  String get msInfoFloatingTitle => 'फ़्लोटिंग दर';

  @override
  String get msInfoFloatingLine =>
      'फ़्लोटिंग दर ऋणदाता के बेंचमार्क के साथ बदलती है, इसलिए ऋण के दौरान बदल सकती है. जब ऋणदाता इसे बदले, यहां दर्ज करें ताकि शेड्यूल सही रहे.';

  @override
  String get msInfoXirrTitle => 'XIRR';

  @override
  String get msInfoXirrLine =>
      'आपका सालाना रिटर्न, यह ध्यान में रखते हुए कि हर रकम कब लगी और कब निकली. इससे SIP और FD की सही तुलना होती है.';

  @override
  String msInfoXirrEx(String amount, String invested, String value) {
    return '3 साल तक हर महीने $amount यानी $invested निवेश. आज इसका मूल्य $value है.';
  }

  @override
  String get msInfoXirrRow1 => 'कुल लाभ';

  @override
  String get msInfoXirrRow2 => 'XIRR';

  @override
  String msInfoXirrValue(String pct) {
    return 'सालाना $pct';
  }

  @override
  String get msInfoRealizedTitle => 'अप्राप्त और प्राप्त लाभ';

  @override
  String get msInfoRealizedLine =>
      'अप्राप्त लाभ कागज़ पर है: आज सब बेचने पर जो लाभ होगा. प्राप्त लाभ वह है जो आपने पहले से निकाले पैसे पर सच में कमाया.';

  @override
  String get msInfoProportionalTitle => 'निकासी कैसे गिनी जाती है';

  @override
  String get msInfoProportionalLine =>
      'जब आप किसी होल्डिंग का कुछ हिस्सा निकालते हैं, तो निवेश की गई राशि उसी अनुपात में घटती है जितना मूल्य आपने निकाला.';

  @override
  String msInfoProportionalEx(String value, String invested, String amount) {
    return 'मूल्य $value, निवेश $invested. आप $amount निकालते हैं, जो मूल्य का 20% है.';
  }

  @override
  String get msInfoProportionalRow1 => 'निवेश इतना घटता है';

  @override
  String get msInfoProportionalRow2 => 'प्राप्त लाभ';

  @override
  String get msInfoProportionalRow3 => 'बचा निवेश';

  @override
  String get msInfoStepupTitle => 'सालाना स्टेप-अप';

  @override
  String get msInfoStepupLine =>
      'आपकी SIP साल में एक बार तय प्रतिशत या राशि से बढ़ती है, आमतौर पर आपकी सैलरी के साथ.';

  @override
  String msInfoStepupEx(String amount) {
    return 'हर महीने $amount, 10% स्टेप-अप के साथ.';
  }

  @override
  String msInfoStepupRow(String n) {
    return 'साल $n';
  }

  @override
  String get msInfoCompoundingTitle => 'चक्रवृद्धि';

  @override
  String get msInfoCompoundingLine =>
      'आपके डिपॉज़िट में ब्याज कितनी बार जुड़ता है, ताकि उस पर भी ब्याज मिले. जितनी ज़्यादा बार, उतना थोड़ा ज़्यादा.';

  @override
  String msInfoCompoundingEx(String amount) {
    return '$amount, 7% पर 5 साल के लिए.';
  }

  @override
  String get msInfoPayoutTitle => 'भुगतान का प्रकार';

  @override
  String get msInfoPayoutLine =>
      'संचयी में ब्याज डिपॉज़िट में जुड़ता है और सब परिपक्वता पर मिलता है. पेआउट में ब्याज हर महीने, तिमाही या साल आपके बैंक खाते में आता है.';

  @override
  String get msInfoPayoutRow1 => 'संचयी, परिपक्वता पर';

  @override
  String get msInfoPayoutRow2 => 'तिमाही पेआउट';

  @override
  String msInfoPayoutRow2Value(String amount) {
    return 'हर तिमाही $amount';
  }

  @override
  String get msInfoPayoutRow3 => 'तिमाही पेआउट, परिपक्वता पर';

  @override
  String get msInfoAccruedTitle => 'आज का मूल्य';

  @override
  String get msInfoAccruedLine =>
      'फ़िक्स्ड डिपॉज़िट का आज का मूल्य, अब तक कमाए पर अभी न मिले ब्याज सहित. Kuber इसे हर दिन निकालता है, इसलिए आपको कभी अपडेट नहीं करना पड़ता.';

  @override
  String get msInfoUpdatedTitle => 'पिछला अपडेट';

  @override
  String get msInfoUpdatedLine =>
      'बाज़ार भाव हर दिन बदलते हैं, पर Kuber को सिर्फ़ आपका डाला आखिरी मूल्य पता है. 30 दिन से पुराने मूल्य चिह्नित होते हैं ताकि आप जानें किन्हें अपडेट करना है.';

  @override
  String get msInfoMonthlyTitle => 'मासिक राशि कैसे निकलती है';

  @override
  String get msInfoMonthlyLine =>
      'जो मासिक नहीं है, उसे प्रति महीने की लागत में बदला जाता है. हर चीज़ एक ही बार गिनी जाती है, भले ही वह ऋण या निवेश में भी दिखे.';

  @override
  String msInfoMonthlyRow1(String amount) {
    return 'हर साल $amount';
  }

  @override
  String msInfoMonthlyRow2(String amount) {
    return 'हर 3 महीने $amount';
  }

  @override
  String msInfoMonthlyRow3(String amount) {
    return 'हर हफ़्ते $amount';
  }

  @override
  String get msInfoMonthlyAfter =>
      'हफ़्तों के लिए 52 हफ़्ते ÷ 12. रोज़ वाली चीज़ों के लिए महीने में 30 दिन.';

  @override
  String get msRecUndo => 'वापस लें';

  @override
  String get msLoansFirstEmiDate => 'पहली EMI की तारीख';

  @override
  String get msLoansNextEmiDate => 'अगली EMI की तारीख';

  @override
  String get appDrawerSection => 'ऐप ड्रॉअर';

  @override
  String get appDrawerDescription =>
      'Kuber Cards, Notes या Reminders को अपने फ़ोन की ऐप सूची में अलग आइकन दें.';

  @override
  String get appDrawerAdd => 'ऐप ड्रॉअर में जोड़ें';

  @override
  String get appDrawerRemove => 'ऐप ड्रॉअर से हटाएं';

  @override
  String get appDrawerCards => 'Kuber Cards';

  @override
  String get appDrawerNotes => 'Kuber Notes';

  @override
  String get appDrawerReminders => 'रिमाइंडर';

  @override
  String appDrawerAdded(String name) {
    return '$name ऐप ड्रॉअर में जोड़ा गया. दिखने में थोड़ा समय लग सकता है.';
  }

  @override
  String appDrawerRemoved(String name) {
    return '$name ऐप ड्रॉअर से हटाया गया';
  }

  @override
  String get appDrawerFailed => 'ऐप ड्रॉअर नहीं बदल सका. फिर कोशिश करें.';

  @override
  String get msLoansChangeRateShort => 'दर बदलें';

  @override
  String msLoansPageOf(String n, String total) {
    return 'साल $n / $total';
  }

  @override
  String get msLoansPrevYear => 'पिछला साल';

  @override
  String get msLoansNextYear => 'अगला साल';

  @override
  String get msLoansRecordAutoHelpNoAccount =>
      'EMI वाले दिन Kuber उस खाते से EMI दर्ज करेगा जिससे आप भुगतान करते हैं.';

  @override
  String get betaTag => 'बीटा';

  @override
  String get appDrawerCardsSub => 'Kuber Cards को ऐप ड्रॉअर में जोड़ें';

  @override
  String get appDrawerNotesSub => 'Kuber Notes को ऐप ड्रॉअर में जोड़ें';

  @override
  String get appDrawerRemindersSub => 'रिमाइंडर को ऐप ड्रॉअर में जोड़ें';

  @override
  String get msLoansViewSchedule => 'EMI शेड्यूल देखें';

  @override
  String get msLoansExtraChoose => 'क्या बदलना चाहिए?';

  @override
  String get msLoansExtraHelp =>
      'अतिरिक्त भुगतान से बकाया घटता है, इसलिए अब से ब्याज कम लगेगा. चुनें कि यह बचत कैसे चाहिए.';

  @override
  String msLoansReduceTenureHow(String emi) {
    return 'हर महीने $emi देते रहें. ऋण जल्दी खत्म होगा.';
  }

  @override
  String get msLoansReduceEmiHow => 'अंतिम तारीख वही रहेगी. हर EMI कम होगी.';

  @override
  String msLoansReduceTenureResult(String emi, String month, String n) {
    return 'EMI $emi ही रहेगी · $month में खत्म, $n महीने पहले';
  }

  @override
  String msLoansReduceEmiResult(String month, String emi) {
    return 'अभी की तरह $month में खत्म · EMI $emi होगी';
  }

  @override
  String get communityTelegramTitle => 'Kuber कम्युनिटी से जुड़ें';

  @override
  String get communityTelegramSubtitle =>
      'खबरों, सुझावों और मदद के लिए आधिकारिक Telegram चैनल';

  @override
  String get ueTitle => 'आने वाले इवेंट';

  @override
  String get ueViewList => 'सूची';

  @override
  String get ueViewCalendar => 'कैलेंडर';

  @override
  String get ueFilter => 'फ़िल्टर';

  @override
  String get ueFilterHint => 'सूची और कैलेंडर दोनों पर लागू।';

  @override
  String get ueFilterShow => 'दिखाएं';

  @override
  String get ueFilterType => 'प्रकार';

  @override
  String get ueFilterReset => 'रीसेट';

  @override
  String ueA11yFilter(int count) {
    return 'फ़िल्टर, $count लागू';
  }

  @override
  String get ueRange7 => 'अगले 7 दिन';

  @override
  String get ueRange30 => 'अगले 30 दिन';

  @override
  String get ueRange90 => 'अगले 90 दिन';

  @override
  String get ueTypeAll => 'सभी';

  @override
  String get ueTypeReminders => 'रिमाइंडर';

  @override
  String get ueTypeEmis => 'EMI';

  @override
  String get ueTypeSips => 'SIP';

  @override
  String get ueTypeRecurring => 'आवर्ती';

  @override
  String get ueTypeLedger => 'लेजर';

  @override
  String get uePillReminder => 'रिमाइंडर';

  @override
  String get uePillEmi => 'EMI';

  @override
  String get uePillSip => 'SIP';

  @override
  String get uePillFd => 'FD';

  @override
  String get uePillRecurring => 'आवर्ती';

  @override
  String get uePillLedger => 'लेजर';

  @override
  String get uePillCard => 'क्रेडिट कार्ड';

  @override
  String ueEmptyList(int days) {
    return 'अगले $days दिनों में कोई इवेंट नहीं';
  }

  @override
  String get ueEmptyListHint =>
      'रिमाइंडर, EMI, SIP, आवर्ती और लेजर की तारीखें यहां दिखती हैं।';

  @override
  String ueOutAmount(String amount) {
    return '$amount खर्च';
  }

  @override
  String ueInAmount(String amount) {
    return '$amount आय';
  }

  @override
  String ueCardBills(String amount) {
    return 'कार्ड बिल $amount';
  }

  @override
  String ueDayToday(String date) {
    return 'आज, $date';
  }

  @override
  String get ueCardNote =>
      'कार्ड बिल कुल में शामिल नहीं हैं। वह खर्च कार्ड इस्तेमाल करते समय दर्ज हो चुका है।';

  @override
  String get ueEmptyDay => 'इस दिन के लिए कुछ तय नहीं';

  @override
  String get ueEmptyMonth => 'इस महीने कुछ तय नहीं';

  @override
  String get ueStatusUpcoming => 'आने वाला';

  @override
  String get ueStatusConfirm => 'पुष्टि चाहिए';

  @override
  String get ueStatusDone => 'पूरा';

  @override
  String get ueStatusSkipped => 'छोड़ा गया';

  @override
  String get ueStatusOverdue => 'बकाया';

  @override
  String get ueLegendTitle => 'कैलेंडर के बारे में';

  @override
  String get ueLegendIntro =>
      'हर बिंदु एक इवेंट है। 3 बिंदु तक दिखते हैं, फिर गिनती।';

  @override
  String get ueLegendReminders => 'रिमाइंडर';

  @override
  String get ueLegendEmis => 'EMI';

  @override
  String get ueLegendSips => 'SIP और FD';

  @override
  String get ueLegendRecurring => 'आवर्ती';

  @override
  String get ueLegendLedger => 'उधार दिया और लिया';

  @override
  String get ueLegendCards => 'क्रेडिट कार्ड';

  @override
  String get ueLegendDays => 'दिन';

  @override
  String get ueLegendToday => 'आज';

  @override
  String get ueLegendSelected => 'चुना हुआ';

  @override
  String get ueLegendOverdue => 'बकाया';

  @override
  String get ueLegendSkipped => 'छोड़ा गया';

  @override
  String get ueLegendOtherMonth => 'दूसरा महीना';

  @override
  String get ueLegendTotals =>
      'खर्च और आय पूरे महीने का जोड़ है, छोड़े गए आइटम और बिना राशि वाले रिमाइंडर के बिना। कार्ड बिल अलग दिखते हैं, क्योंकि वह खर्च कार्ड इस्तेमाल करते समय दर्ज हो चुका है।';

  @override
  String ueA11yToday(String date) {
    return 'आज, $date';
  }

  @override
  String get ueA11ySelected => 'चुना हुआ';

  @override
  String ueA11yEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इवेंट',
      one: '1 इवेंट',
      zero: 'कोई इवेंट नहीं',
    );
    return '$_temp0';
  }

  @override
  String ueA11yDue(String amount) {
    return '$amount देय';
  }

  @override
  String ueA11yCardBill(String amount) {
    return 'कार्ड बिल $amount';
  }

  @override
  String ueA11yOverdue(int count) {
    return '$count बकाया';
  }

  @override
  String ueA11yConfirm(int count) {
    return '$count की पुष्टि चाहिए';
  }

  @override
  String get ueA11yHidden => 'राशि छिपी है';

  @override
  String ueA11yOtherMonthNext(String date) {
    return '$date, अगला महीना';
  }

  @override
  String ueA11yOtherMonthPrev(String date) {
    return '$date, पिछला महीना';
  }

  @override
  String ueA11yPrevMonth(String month) {
    return 'पिछला महीना, $month';
  }

  @override
  String ueA11yNextMonth(String month) {
    return 'अगला महीना, $month';
  }

  @override
  String ueA11yWeekCollapsed(String date) {
    return '$date का सप्ताह, छोटा किया गया। महीना देखने के लिए दो बार टैप करें।';
  }

  @override
  String get ueA11yHandle => 'पूरा महीना दिखाएं';

  @override
  String get themeExpressiveTitle => 'रंगीन पृष्ठभूमि';

  @override
  String get themeExpressiveSubtitle => 'पृष्ठभूमि में थीम का रंग हल्का दिखे';

  @override
  String get themePureBlackTitle => 'गहरा काला';

  @override
  String get themePureBlackSubtitle =>
      'डार्क मोड में काली पृष्ठभूमि। OLED स्क्रीन पर बैटरी बचती है।';

  @override
  String get themePureBlackDisabledA11y =>
      'गहरा काला। बंद। डार्क मोड में काम करता है।';

  @override
  String get msLoansReopen => 'लोन फिर से खोलें';

  @override
  String msLoansReopenTitle(String name) {
    return '$name फिर से खोलें?';
  }

  @override
  String get msLoansReopenBody =>
      'इसकी EMI अगली देय तारीख से फिर शुरू होंगी। बंद रहने के समय की कोई EMI नहीं जुड़ेगी।';

  @override
  String get msLoansUpdateOutstanding => 'बकाया अपडेट करें';

  @override
  String get msLoansOutstandingPrincipal => 'बकाया मूलधन';

  @override
  String get msLoansAsOn => 'इस तारीख को';

  @override
  String get msLoansAdjReason => 'कारण';

  @override
  String get msLoansAdjMatchBank => 'बैंक स्टेटमेंट से मिलाएं';

  @override
  String get msLoansAdjMatchBankSub => 'आपका बैंक अलग बकाया दिखाता है।';

  @override
  String get msLoansAdjInterestAdded => 'बिना चुकाया ब्याज लोन में जुड़ा';

  @override
  String get msLoansAdjInterestAddedSub =>
      'आपके बैंक ने ब्याज को बकाया में जोड़ा, जैसे मोरेटोरियम के दौरान।';

  @override
  String msLoansKuberOutstandingOn(String date) {
    return '$date को Kuber का बकाया';
  }

  @override
  String get msLoansAdjDifference => 'अंतर';

  @override
  String get msLoansKeepEmiChangeEnd => 'EMI वही, अंतिम तारीख बदले';

  @override
  String get msLoansKeepEndChangeEmi => 'अंतिम तारीख वही, EMI बदले';

  @override
  String msLoansKeepEmiResult(String emi, String month) {
    return 'EMI $emi रहेगी · $month में खत्म';
  }

  @override
  String msLoansKeepEndResult(String month, String emi) {
    return '$month में खत्म · EMI $emi होगी';
  }

  @override
  String get msLoansRemainingInterest => 'बाकी ब्याज';

  @override
  String get msLoansAdjErrNegative => 'बकाया 0 से कम नहीं हो सकता।';

  @override
  String get msLoansAdjZeroTitle => 'चुकाने को कुछ नहीं बचा?';

  @override
  String get msLoansAdjZeroBody =>
      '0 बकाया का मतलब है लोन चुक गया। इसे बंद करें?';

  @override
  String get msLoansAdjSaveOnly => 'सिर्फ सेव करें';

  @override
  String get msLoansAdjSaved => 'बकाया अपडेट हुआ';

  @override
  String msLoansEventAdjusted(String amount, String date) {
    return 'बकाया अपडेट $amount · $date';
  }

  @override
  String msLoansEventInterestAdded(String amount, String date) {
    return 'लोन में ब्याज जुड़ा $amount · $date';
  }

  @override
  String get msLoansEventAdjSubTenure => 'EMI वही, अंतिम तारीख बदली';

  @override
  String get msLoansEventAdjSubEmi => 'अंतिम तारीख वही, EMI बदली';

  @override
  String get msLoansEventDeleted => 'हटाया गया';

  @override
  String get msLoansInterestAdded => 'लोन में जुड़ा ब्याज';

  @override
  String msLoansRecalcTitle(int count) {
    return '$count बाद की EMI का बंटवारा फिर से गिनें, जिन्हें आपने नहीं बदला?';
  }

  @override
  String msLoansRecalcBody(String before, String after) {
    return 'उन EMI में ब्याज अभी $before है और फिर से गिनने पर $after होगा। आपकी बदली EMI वैसी ही रहेंगी।';
  }

  @override
  String get msLoansRecalc => 'फिर से गिनें';

  @override
  String get msLoansKeepAsIs => 'जैसा है रहने दें';

  @override
  String msLoansRecalcDone(int count) {
    return '$count EMI अपडेट हुईं';
  }

  @override
  String get msLoansDeleteExtraTitle => 'यह अतिरिक्त भुगतान हटाएं?';

  @override
  String get msLoansDeleteExtraBody =>
      'इसके ट्रांजैक्शन भी हटेंगे और बकाया फिर बढ़ेगा।';

  @override
  String get msLoansDeleteAdjTitle => 'यह अपडेट हटाएं?';

  @override
  String get msLoansDeleteAdjBody => 'बकाया फिर से Kuber के आंकड़े पर आ जाएगा।';

  @override
  String get msTxnEdited => 'बदला गया';

  @override
  String get msTxnSplitHelper =>
      'इन्हें अपने बैंक से मिलाएं। ये हमेशा EMI के बराबर जुड़ते हैं।';

  @override
  String get msTxnSplitErr => 'मूलधन और ब्याज 0 से कम नहीं हो सकते।';

  @override
  String get msInfoSplitEditedTitle => 'बदला गया बंटवारा';

  @override
  String get msInfoSplitEditedLine =>
      'आपने यह बंटवारा अपने बैंक से मिलाने के लिए बदला। Kuber बकाया के लिए आपके आंकड़े लेता है और आगे की EMI वहीं से अनुमान लगाता है।';

  @override
  String get msInfoAdjustBankLine =>
      'जब बैंक स्टेटमेंट में बकाया Kuber से अलग हो, तब इसका उपयोग करें। Kuber उस तारीख से आपके आंकड़े से चलता है।';

  @override
  String get msInfoAdjustInterestLine =>
      'कुछ बैंक न चुकाया ब्याज, जैसे मोरेटोरियम में या EMI शुरू होने से पहले, बकाया में जोड़ देते हैं। यह लोन के कुल ब्याज में गिना जाता है। यह खर्च नहीं है, क्योंकि आपके खाते से पैसा नहीं गया।';

  @override
  String get msInfoRemainingLine =>
      'बाकी ब्याज आपके बकाया, दर और EMI पर निर्भर करता है, इसलिए Kuber इसे गिनता है। इसके बजाय बकाया या दर अपडेट करें।';

  @override
  String get msLoansPastEmis => 'पिछली EMI को ट्रांजैक्शन के रूप में जोड़ें';

  @override
  String get msInfoPastEmisLine =>
      'Kuber लोन के हर बीते महीने के लिए एक EMI ट्रांजैक्शन जोड़ता है, मूलधन और ब्याज के साथ। आपके खाते का बैलेंस कुल रकम से घटेगा, किसी भी भुगतान की तरह। बिना पिछले ट्रांजैक्शन के आज से शुरू करने के लिए इसे बंद रखें।';

  @override
  String get msLoansPastEmisHelp =>
      'पहली EMI की तारीख से आज तक हर EMI को ट्रांजैक्शन के रूप में बनाता है।';

  @override
  String msLoansPastEmisPreview(
    int count,
    String from,
    String to,
    String account,
    String amount,
  ) {
    return '$from से $to तक $count EMI जोड़ेगा और $account का बैलेंस $amount घटाएगा।';
  }

  @override
  String msLoansPastEmisPreviewNoAccount(
    int count,
    String from,
    String to,
    String amount,
  ) {
    return '$from से $to तक $count EMI जोड़ेगा, कुल $amount।';
  }

  @override
  String msLoansPastEmisRemoveTitle(int count) {
    return 'इस स्विच से जोड़ी गई $count पिछली EMI हटाएं?';
  }

  @override
  String get msLoansPastEmisRemoveBody =>
      'आपकी बदली EMI रहेंगी। हटाई गई EMI जितना खाते का बैलेंस वापस बढ़ेगा।';

  @override
  String get msLoansKeep => 'रखें';

  @override
  String get msLoansRemove => 'हटाएं';

  @override
  String msLoansPastEmisRemoved(int removed, int kept) {
    return '$removed पिछली EMI हटाईं। आपकी बदली $kept रखीं।';
  }

  @override
  String get bgStepPastEmis => 'पिछली EMI जोड़ रहे हैं…';

  @override
  String bgJobPercent(String text, int percent) {
    return '$text $percent%';
  }

  @override
  String bgJobsRunning(String text, int count) {
    return '$text ($count काम)';
  }

  @override
  String get bgJobFailed => 'कुछ गलत हो गया';

  @override
  String get bgDetails => 'विवरण';

  @override
  String get bgDetailsTitle => 'क्या गलत हुआ';

  @override
  String get bgAddedOne => '1 ट्रांजैक्शन जोड़ा';

  @override
  String bgAdded(int count) {
    return '$count ट्रांजैक्शन जोड़े';
  }

  @override
  String get bgBackupSaved => 'बैकअप सेव हुआ';

  @override
  String get accountTypeOverdraft => 'ओवरड्राफ्ट';

  @override
  String get accountOverdraftHint => 'जैसे HDFC ओवरड्राफ्ट';

  @override
  String get accountOverdraftSub => 'उधार पैसे के लिए, जैसे ओवरड्राफ्ट।';

  @override
  String get accountOverdraftInfoLine =>
      'इसका उपयोग उधार पैसे के लिए करें, जैसे ओवरड्राफ्ट या क्रेडिट लाइन। Loans में ट्रैक की गई EMI अब भी वहीं चुने खाते से जाती हैं।';

  @override
  String get accountAmountOwed => 'बकाया रकम';

  @override
  String get accountLimitOptional => 'सीमा (वैकल्पिक)';

  @override
  String accountAvailable(String amount) {
    return 'उपलब्ध $amount';
  }

  @override
  String get accountOwedLabel => 'बकाया';

  @override
  String accountOverLimit(String amount) {
    return 'यह सीमा से $amount ज़्यादा है।';
  }

  @override
  String get smsTodayLabel => 'आज ट्रैक नहीं हुए';

  @override
  String get smsTodaySpentLabel => 'खर्च';

  @override
  String get smsTodayReceivedLabel => 'मिले';

  @override
  String smsTodayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SMS अभी जोड़े नहीं गए',
      one: '1 SMS अभी जोड़ा नहीं गया',
    );
    return '$_temp0';
  }

  @override
  String smsTodayCountNoAmount(int count, int missing) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count SMS अभी जोड़े नहीं गए',
      one: '1 SMS अभी जोड़ा नहीं गया',
    );
    String _temp1 = intl.Intl.pluralLogic(
      missing,
      locale: localeName,
      other: '$missing बिना राशि',
      one: '1 बिना राशि',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String get smsTodayCaughtTitle => 'आज का सब हिसाब हो गया';

  @override
  String get smsTodayCaughtBody => 'आज के सभी SMS निपट गए।';

  @override
  String get smsTodayNoneBody => 'आज अभी तक कोई बैंक SMS नहीं।';

  @override
  String get smsRowNoAmount => 'राशि नहीं';

  @override
  String smsWidgetSpentUntracked(String amount) {
    return 'SMS से $amount के खर्च ट्रैक नहीं हुए';
  }

  @override
  String smsWidgetCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज के $count SMS अभी जोड़े नहीं गए',
      one: 'आज का 1 SMS अभी जोड़ा नहीं गया',
    );
    return '$_temp0';
  }

  @override
  String get smsMenuDismissAll => 'सभी हटाएँ';

  @override
  String smsDismissAllTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count मैसेज हटाएँ?',
      one: '1 मैसेज हटाएँ?',
    );
    return '$_temp0';
  }

  @override
  String get smsDismissAllBody =>
      'ये Dismissed टैब में चले जाएँगे। आप उन्हें वहाँ से अब भी जोड़ सकते हैं।';

  @override
  String get smsDismissAllBodyOne =>
      'यह Dismissed टैब में चला जाएगा। आप इसे वहाँ से अब भी जोड़ सकते हैं।';

  @override
  String smsDismissAllConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी हटाएँ',
      one: 'हटाएँ',
    );
    return '$_temp0';
  }

  @override
  String smsDismissedSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मैसेज हटाए गए',
      one: '1 मैसेज हटाया गया',
    );
    return '$_temp0';
  }

  @override
  String get msLoansReceivedIn => 'लोन की राशि कहाँ मिली';

  @override
  String get msLoansReceivedInHelp =>
      'वह खाता चुनें जिसमें बैंक ने लोन दिया। Kuber इसे वहाँ जोड़ता है, आय में नहीं गिनता।';

  @override
  String get msLoansNotRecorded => 'दर्ज नहीं';

  @override
  String get msLoansInParts => 'लोन किस्तों में मिला?';

  @override
  String get msLoansInPartsSub => 'बैंक इसे चरणों में देता है';

  @override
  String get msLoansSanctioned => 'स्वीकृत राशि';

  @override
  String get msLoansReleasedSoFar => 'अब तक मिला';

  @override
  String get msLoansAddPart => 'हिस्सा जोड़ें';

  @override
  String get msLoansReceivedInShort => 'कहाँ मिला';

  @override
  String get msLoansPartsHelp =>
      'होम लोन अक्सर सीधे बिल्डर को दिए जाते हैं। अगर पैसा आपको नहीं मिला तो दर्ज नहीं चुनें।';

  @override
  String msLoansPartsSummary(String released, String sanctioned) {
    return '$sanctioned में से $released मिला';
  }

  @override
  String get msLoansFullyReleased => 'पूरा मिल गया';

  @override
  String get msLoansErrOverSanctioned =>
      'कुल मिली राशि स्वीकृत राशि से ज़्यादा नहीं हो सकती।';

  @override
  String get msLoansErrPartDate =>
      'हिस्से की तारीख शुरुआत से पहले या भविष्य में नहीं हो सकती।';

  @override
  String get msLoansErrPartAmount => 'राशि 0 से ज़्यादा होनी चाहिए।';

  @override
  String get msLoansStartDate => 'लोन शुरू होने की तारीख';

  @override
  String msLoansPartTitle(String number) {
    return 'हिस्सा $number';
  }

  @override
  String get msLoansDeletePartTitle => 'यह हिस्सा हटाएँ?';

  @override
  String get msLoansDeletePartBody => 'इससे यह राशि लोन से घट जाएगी।';

  @override
  String get msLoansDeletePartTxnBody =>
      'इससे यह राशि लोन से घट जाएगी। इसका आपके खाते में एक लेन-देन भी है। उसे भी हटाएँ?';

  @override
  String get msLoansKeepTxn => 'लेन-देन रखें';

  @override
  String get msLoansDeleteTxn => 'लेन-देन हटाएँ';

  @override
  String get msLoansPartsOffTitle => 'सिर्फ़ पहला हिस्सा रखें?';

  @override
  String get msLoansPartsOffBody =>
      'बाकी हिस्से और उनके लेन-देन हटा दिए जाएँगे।';

  @override
  String get msLoansPreEmiTitle => 'EMI शुरू होने से पहले का ब्याज';

  @override
  String get msLoansPreEmiPay => 'मैं हर महीने भरता हूँ';

  @override
  String get msLoansPreEmiPaySub =>
      'Kuber हर महीने का ब्याज आपके EMI खाते से दर्ज करता है।';

  @override
  String get msLoansPreEmiAdd => 'बैंक इसे लोन में जोड़ता है';

  @override
  String get msLoansPreEmiAddSub =>
      'यह आपके बकाया में जुड़ता है। किसी खाते से पैसा नहीं जाता।';

  @override
  String get msLoansPreEmiDay => 'ब्याज लगने का दिन';

  @override
  String get msLoansPreEmiDayHelp =>
      'आमतौर पर आपकी EMI का दिन। अपना बैंक स्टेटमेंट देखें।';

  @override
  String get msLoansPreEmiAdded => 'EMI से पहले जुड़ा ब्याज';

  @override
  String msLoansPreEmiNotice(String amount) {
    return 'Kuber अब $amount निकाल रहा है। इसे इस्तेमाल करें?';
  }

  @override
  String get msLoansUse => 'इस्तेमाल करें';

  @override
  String get msLoansKeepMine => 'मेरा रखें';

  @override
  String msLoansPreEmiPreview(String amount, String date, String interest) {
    return 'EMI $amount पर शुरू · $date को खत्म · कुल ब्याज $interest';
  }

  @override
  String get msLoansAddToLoan => 'लोन में जोड़ें';

  @override
  String get msLoansWhatAdded => 'क्या जोड़ा गया';

  @override
  String get msLoansAddReleased => 'पैसा मिला';

  @override
  String get msLoansAddReleasedSub => 'लोन का एक नया हिस्सा।';

  @override
  String get msLoansAddCharges => 'शुल्क जोड़े गए';

  @override
  String get msLoansAddChargesSub => 'बीमा या शुल्क जो बैंक ने लोन में जोड़े।';

  @override
  String get msLoansAddInterest => 'बकाया ब्याज';

  @override
  String get msLoansAddInterestSub => 'ब्याज जो बैंक ने आपके बकाया में जोड़ा।';

  @override
  String get msLoansNote => 'नोट';

  @override
  String get msLoansAddedSaved => 'लोन में जोड़ा गया';

  @override
  String msLoansAboveSanctioned(String amount) {
    return 'इससे लोन $amount से ऊपर चला जाएगा। स्वीकृत राशि बढ़ाएँ?';
  }

  @override
  String get msLoansIncrease => 'बढ़ाएँ';

  @override
  String msLoansEventReleased(String amount, String date) {
    return 'मिला $amount · $date';
  }

  @override
  String msLoansEventChargeAdded(String amount, String date) {
    return 'शुल्क जोड़ा $amount · $date';
  }

  @override
  String msLoansEventUnpaidInterest(String amount, String date) {
    return 'बकाया ब्याज $amount · $date';
  }

  @override
  String msLoansReleasedOf(String released, String sanctioned) {
    return '$sanctioned में से $released मिला';
  }

  @override
  String get msLoansChargesAdded => 'लोन में जुड़े शुल्क';

  @override
  String get msLoansCycleAdded => 'ब्याज जोड़ा गया';

  @override
  String get msLoansCyclePaid => 'ब्याज भरा';

  @override
  String msLoansPreEmiAdjusted(String amount) {
    return 'आपके आँकड़े $amount से मिलाया';
  }

  @override
  String get msLoansPartDeleted => 'हटा दिया गया';

  @override
  String get msInfoPartsLine =>
      'कुछ लोन, जैसे बन रहे घर के होम लोन, हिस्सों में दिए जाते हैं। ब्याज सिर्फ़ मिली राशि पर लगता है।';

  @override
  String get msInfoReceivedInLine =>
      'वह खाता जहाँ लोन का पैसा पहुँचा। Kuber इसे उस खाते के बैलेंस में जोड़ता है। यह कभी आय नहीं गिना जाता। अगर बैंक ने किसी और को दिया तो दर्ज नहीं चुनें।';

  @override
  String get msInfoPreEmiPayLine =>
      'EMI शुरू होने तक आप हर महीने मिली राशि का ब्याज भरते हैं। Kuber इसे आपके EMI खाते से ब्याज खर्च के रूप में दर्ज करता है। यह ब्याज-केवल अवधि जैसा ही है।';

  @override
  String get msInfoPreEmiAddLine =>
      'EMI शुरू होने तक आप कुछ नहीं भरते। हर महीने का ब्याज आपके बकाया में जुड़ता है और आगे उस पर भी ब्याज लगता है। किसी खाते से पैसा नहीं जाता, इसलिए यह आपके खर्च में नहीं दिखता।';

  @override
  String get msInfoPreEmiCalcLine =>
      'EMI से पहले का समय मिली राशि में कितना जोड़ता है: जुड़ा ब्याज और शुल्क, घटाकर आपके भुगतान। Kuber इसे आपकी दर पर 365 दिन के हिसाब से रोज़ निकालता है। बैंक स्टेटमेंट में कुछ और हो तो बदलें, पहली EMI से आपका आँकड़ा चलेगा।';

  @override
  String get msInfoAddReleasedLine =>
      'बैंक ने लोन का और हिस्सा दिया। यह आपके बकाया में जुड़ता है और उस तारीख से उस पर ब्याज लगता है।';

  @override
  String get msInfoAddChargesLine =>
      'कुछ ऐसा जो बैंक ने लोन में जोड़ा, जैसे बीमा या प्रोसेसिंग फ़ीस। उस तारीख से उस पर ब्याज लगता है। यह खर्च नहीं है, क्योंकि किसी खाते से पैसा नहीं गया।';

  @override
  String get msInfoAddInterestLine =>
      'ब्याज जो आपने नहीं भरा और बैंक ने लोन में जोड़ दिया, जैसे मोरेटोरियम में। इससे बकाया बढ़ता है और यह आपके कुल ब्याज में गिना जाता है।';

  @override
  String get msLoansKeepFirst => 'पहला हिस्सा रखें';

  @override
  String get cardBiometricOn => 'Kuber Cards के लिए बायोमेट्रिक अनलॉक चालू।';

  @override
  String get cardBiometricOff => 'Kuber Cards के लिए बायोमेट्रिक अनलॉक बंद।';

  @override
  String get cardBiometricUnavailable =>
      'इस फ़ोन पर फ़िंगरप्रिंट, फ़ेस या स्क्रीन लॉक सेट नहीं है। अपना Kuber Cards PIN इस्तेमाल करें।';

  @override
  String get cardBiometricUnlockFirst =>
      'पहले PIN से Kuber Cards खोलें, फिर इसे चालू करें।';

  @override
  String get cardBiometricOpen => 'खोलें';

  @override
  String get cardBiometricFailed => 'बायोमेट्रिक अनलॉक चालू नहीं हो सका।';

  @override
  String get setCardsBiometric => 'Kuber Cards बायोमेट्रिक';

  @override
  String get setCardsBiometricSub => 'फ़िंगरप्रिंट या फ़ेस से कार्ड खोलें';

  @override
  String get setCardsPin => 'Kuber Cards PIN बदलें';

  @override
  String get setCardsPinSub => 'कार्ड खोलने वाला PIN बदलें';

  @override
  String get setGroupLook => 'रूप और अनुभव';

  @override
  String get setGroupPrefs => 'ऐप पसंद';

  @override
  String get setGroupPrivacy => 'निजता और सुरक्षा';

  @override
  String get setGroupData => 'डेटा और बैकअप';

  @override
  String get setGroupActivity => 'गतिविधि';

  @override
  String get setGroupActivitySub => 'आने वाले इवेंट और आपकी स्टोरी आर्काइव';

  @override
  String get setPrivacyLockOn => 'ऐप लॉक चालू';

  @override
  String get setPrivacyLockOff => 'ऐप लॉक बंद';

  @override
  String get setNotifAllowed => 'सूचनाएँ चालू हैं';

  @override
  String get setNotifBlocked => 'सूचनाएँ बंद हैं';

  @override
  String get setNotifAllowedSub => 'Kuber आपके रिमाइंडर और अलर्ट भेज सकता है।';

  @override
  String get setNotifBlockedSub =>
      'रिमाइंडर और अलर्ट आप तक नहीं पहुँचेंगे। चालू करने के लिए टैप करें।';

  @override
  String get setNotifInbox => 'सूचना इनबॉक्स';

  @override
  String get setHomeScreenWidgets => 'होम स्क्रीन विजेट';

  @override
  String get setKwPro => 'प्रो सदस्यता खरीद प्रीमियम लाइफ़टाइम';

  @override
  String get setKwName => 'नाम प्रोफ़ाइल';

  @override
  String get setKwTheme => 'डार्क लाइट रंग मोड थीम रात';

  @override
  String get setKwTextSize => 'फ़ॉन्ट अक्षर आकार बड़ा छोटा';

  @override
  String get setKwBottomNav => 'नेविगेशन टैब बार नीचे';

  @override
  String get setKwMoreLayout => 'मोर ग्रिड सूची क्लासिक मॉडर्न लेआउट';

  @override
  String get setKwHomeWidgets => 'होम कार्ड डैशबोर्ड क्रम विजेट';

  @override
  String get setKwAnalyticsWidgets => 'एनालिटिक्स चार्ट क्रम विजेट';

  @override
  String get setKwSuggestions => 'सुझाव टिप होम';

  @override
  String get setKwGetStarted => 'शुरुआत सेटअप चेकलिस्ट';

  @override
  String get setKwGallery => 'लॉन्चर होम स्क्रीन विजेट बैलेंस';

  @override
  String get setKwQuickActions => 'शॉर्टकट लंबा दबाएँ त्वरित';

  @override
  String get setKwAddMenu => 'प्लस बटन जोड़ें शॉर्टकट';

  @override
  String get setKwLanguage => 'भाषा हिंदी अनुवाद';

  @override
  String get setKwCurrency => 'रुपया डॉलर मुद्रा चिह्न';

  @override
  String get setKwNumberFormat => 'लाख करोड़ मिलियन अल्पविराम अंक';

  @override
  String get setKwCurrencyCode => 'कोड चिह्न मुद्रा';

  @override
  String get setKwDefaultAccount => 'डिफ़ॉल्ट बैंक वॉलेट खाता';

  @override
  String get setKwSwipe => 'स्वाइप टैब हटाएँ';

  @override
  String get setKwPrivacyMode => 'राशि छिपाएँ धुंधला निजता';

  @override
  String get setKwBiometric => 'लॉक फ़िंगरप्रिंट फ़ेस अनलॉक सुरक्षा';

  @override
  String get setKwNotesBiometric => 'नोट्स लॉक फ़िंगरप्रिंट';

  @override
  String get setKwCardsBiometric => 'कार्ड वॉल्ट लॉक फ़िंगरप्रिंट फ़ेस';

  @override
  String get setKwCardsPin => 'कार्ड वॉल्ट पिन पासवर्ड';

  @override
  String get setKwDrawer => 'लॉन्चर आइकन ऐप सूची ड्रॉअर';

  @override
  String get setKwNotifications => 'अलर्ट रिमाइंडर अनुमति इनबॉक्स सूचना';

  @override
  String get setKwUpcoming => 'कैलेंडर बिल आने वाले इवेंट';

  @override
  String get setKwStories => 'स्टोरी सार आर्काइव मनी';

  @override
  String get setKwExport => 'निर्यात एक्सपोर्ट CSV PDF डाउनलोड';

  @override
  String get setKwImport => 'आयात इंपोर्ट CSV रीस्टोर बैकअप';

  @override
  String get setKwBackup => 'बैकअप स्वचालित सहेजें रीस्टोर';

  @override
  String get setKwClear => 'हटाएँ रीसेट मिटाएँ साफ़';

  @override
  String get setKwTutorial => 'ट्यूटोरियल मदद गाइड सीखें';

  @override
  String get setKwAbout => 'परिचय संस्करण लाइसेंस संपर्क निजता नीति';

  @override
  String get obStartRestore => 'बैकअप से वापस लाएँ';

  @override
  String get obStartRestoreSub => 'Kuber बैकअप से अपना डेटा वापस लाएँ';

  @override
  String get obStartCsv => 'CSV से इम्पोर्ट करें';

  @override
  String get obStartCsvSub => 'दूसरे ऐप या स्प्रेडशीट से डेटा लाएँ';

  @override
  String get obStartFresh => 'नई शुरुआत करें';

  @override
  String get obRestoreCancelled => 'रीस्टोर रद्द। कुछ नहीं बदला।';

  @override
  String get obImportCancelled => 'इंपोर्ट रद्द। कुछ नहीं बदला।';

  @override
  String get obNotifTitle => 'अपने पैसों पर नज़र रखें';

  @override
  String get obNotifReminders => 'आपके सेट किए रिमाइंडर';

  @override
  String get obNotifCards => 'क्रेडिट कार्ड बिल और देय तारीखें';

  @override
  String get obNotifBudgets => 'सीमा के पास पहुँचने पर बजट अलर्ट';

  @override
  String get obNotifRecorded => 'EMI और दोहराए जाने वाले भुगतान दर्ज होने पर';

  @override
  String get obNotifBackup => 'स्वचालित बैकअप की समस्याएँ';

  @override
  String get obNotifPromise =>
      'Kuber कभी प्रचार वाली सूचनाएँ नहीं भेजता। सिर्फ़ आपके काम के रिमाइंडर और अलर्ट।';

  @override
  String get obNotifAllow => 'सूचनाओं की अनुमति दें';

  @override
  String get obNotifAllowShort => 'अनुमति दें';

  @override
  String get obNotifLater => 'अभी नहीं';

  @override
  String get obTermsTitle => 'आपका डेटा इसी फ़ोन पर रहता है';

  @override
  String get obTermsBody =>
      'Kuber का कोई सर्वर और खाता नहीं है। आप जो जोड़ते हैं वह आपके फ़ोन से बाहर नहीं जाता, इसलिए कोई और उसे वापस नहीं ला सकता। सुरक्षित रखने के लिए अक्सर बैकअप लें।';

  @override
  String get obTermsCheck1 =>
      'मैं नियमित बैकअप लूँगा/लूँगी, ताकि फ़ोन खोने, रीसेट होने या Kuber हटने पर डेटा न खोए।';

  @override
  String get obTermsCheck2 =>
      'मैं समझता/समझती हूँ कि डेवलपर खोया डेटा वापस नहीं ला सकता, और बैकअप व रीस्टोर मेरी ज़िम्मेदारी है।';

  @override
  String get obTermsAgree => 'सहमत और आगे बढ़ें';

  @override
  String get obTermsPrivacy => 'निजता नीति';

  @override
  String get pathSheetTitle => 'त्वरित नेविगेशन';

  @override
  String get pathSheetCurrent => 'आप यहाँ हैं';

  @override
  String get pathSheetHint => 'त्वरित नेविगेशन खोलता है';

  @override
  String get setPathTip =>
      'किसी भी पिछले पेज पर जाने के लिए पेज के शीर्षक पर टैप करें या बैक दबाकर रखें।';

  @override
  String get proFaqTitle => 'अक्सर पूछे जाने वाले सवाल';

  @override
  String get proFaqLifetimeQ => 'क्या लाइफ़टाइम एक बार का भुगतान है?';

  @override
  String get proFaqLifetimeA =>
      'हाँ। आप एक बार भुगतान करते हैं और यह कभी रिन्यू नहीं होता।';

  @override
  String get proFaqIncludedQ =>
      'Pro में क्या मिलता है, और क्या मुफ़्त रहता है?';

  @override
  String get proFaqIncludedA =>
      'Pro में Advanced Analytics, रिमाइंडर, स्वचालित बैकअप और कस्टम थीम मिलते हैं, और SMS Import, Kuber Notes, Ask Kuber और Kuber Cards की सीमाएँ हट जाती हैं। ट्रैकिंग, खाते, बजट, लोन, निवेश, एनालिटिक्स और मैनुअल बैकअप मुफ़्त रहते हैं।';

  @override
  String get proFaqDevicesQ =>
      'क्या मैं Pro एक से ज़्यादा डिवाइस पर इस्तेमाल कर सकता हूँ?';

  @override
  String get proFaqDevicesA =>
      'हाँ, उसी Google खाते से साइन इन किसी भी फ़ोन पर। Kuber इंस्टॉल करें और Restore purchases पर टैप करें। आपका डेटा फ़ोनों के बीच सिंक नहीं होता, उसे ले जाने के लिए बैकअप इस्तेमाल करें।';

  @override
  String get proFaqCancelQ => 'अपनी सदस्यता कैसे रद्द करूँ?';

  @override
  String get proFaqCancelA =>
      'Play Store खोलें, अपनी प्रोफ़ाइल पर टैप करें, फिर Payments and subscriptions। भुगतान की गई अवधि के अंत तक Pro चालू रहता है।';

  @override
  String get proFaqEndsQ => 'Pro खत्म होने पर मेरे डेटा का क्या होता है?';

  @override
  String get proFaqEndsA =>
      'कुछ नहीं हटता। आपका डेटा फ़ोन पर रहता है, और Pro सुविधाएँ मुफ़्त सीमाओं पर लौट आती हैं। थीम Kuber Signature पर लौट आती है।';

  @override
  String get proFaqPhoneQ => 'मैंने फ़ोन बदला। Pro वापस कैसे पाऊँ?';

  @override
  String get proFaqPhoneA =>
      'उसी Google खाते से साइन इन करें, Kuber इंस्टॉल करें, और इस पेज पर Restore purchases टैप करें। डेटा भी लाने के लिए बैकअप रीस्टोर करें।';

  @override
  String get proFaqPromoQ => 'प्रोमो कोड कैसे इस्तेमाल करूँ?';

  @override
  String get proFaqPromoA =>
      'इस पेज पर Redeem promo code टैप करें और अपना कोड डालें। Kuber Google Play का रिडीम पेज खोलता है। लौटने पर Kuber अपने आप जाँच लेता है।';

  @override
  String get proFaqSecureQ => 'क्या मेरा वित्तीय डेटा सुरक्षित है?';

  @override
  String get proFaqSecureA =>
      'यह आपके फ़ोन पर रहता है। Kuber का कोई सर्वर, खाता या एनालिटिक्स नहीं है।';

  @override
  String get proFaqPaymentQ => 'क्या Kuber मेरी भुगतान जानकारी देख सकता है?';

  @override
  String get proFaqPaymentA =>
      'नहीं। भुगतान Google Play संभालता है, और Kuber आपका कार्ड या बैंक विवरण कभी नहीं देखता।';

  @override
  String get proFaqRefundQ => 'क्या मुझे रिफ़ंड मिल सकता है?';

  @override
  String get proFaqRefundA =>
      'रिफ़ंड Google Play अपनी रिफ़ंड नीति के तहत संभालता है।';

  @override
  String get obStartTagline => 'आपका पैसा, आपके फ़ोन पर';

  @override
  String get obLangTitle => 'भाषा चुनें';

  @override
  String get obLangSub => 'आप इसे बाद में सेटिंग्स में बदल सकते हैं';

  @override
  String get obRestoreBusy => 'आपका डेटा वापस आ रहा है';

  @override
  String obRestoreStepTxns(String done, String total) {
    return '$total में से $done लेन-देन';
  }

  @override
  String obRestoreStepItems(String done, String total) {
    return '$total में से $done आइटम';
  }

  @override
  String get obRestoreFailed => 'यह बैकअप वापस नहीं लाया जा सका';

  @override
  String get obRestoreFailedSub =>
      'यह फ़ाइल Kuber बैकअप नहीं है या खराब है। आपके फ़ोन पर कुछ नहीं बदला।';

  @override
  String get obRestoreRetry => 'फिर कोशिश करें';

  @override
  String get obRestoreOtherFile => 'दूसरी फ़ाइल चुनें';

  @override
  String get obCsvBusy => 'आपकी CSV इम्पोर्ट हो रही है';

  @override
  String obCsvStep(String done, String total) {
    return '$total में से $done पंक्तियाँ';
  }

  @override
  String get obCsvFailed => 'यह फ़ाइल इम्पोर्ट नहीं हो सकी';

  @override
  String get obCsvFailedSub =>
      'Kuber यह CSV नहीं पढ़ सकता या यह खराब है। आपके फ़ोन पर कुछ नहीं बदला।';

  @override
  String get obNotifEmi => 'EMI, SIP या सब्सक्रिप्शन';

  @override
  String get obNotifRemindersSub => 'किसी भी भुगतान से पहले याद दिलाना';

  @override
  String get setNotifLedger => 'उधार दिए और लिए पैसों की याद';

  @override
  String get setNotifLedgerSub => 'आपकी तय की गई तारीख पर';

  @override
  String get setNotifPhoneHint =>
      'ये आपके फ़ोन की सेटिंग से चलते हैं। बदलने के लिए किसी पर टैप करें।';

  @override
  String get obNotifBudget => 'बजट अलर्ट';

  @override
  String get obNotifBudgetSub => 'जब आप सीमा के करीब हों';

  @override
  String get obNotifBackupRow => 'बैकअप में समस्या';

  @override
  String get obNotifSampleTitle => 'EMI कल देय है';

  @override
  String get obNotifSampleBody => 'SBI होम लोन · ₹24,350';

  @override
  String get pathSheetSub => 'किसी भी पेज को खोलने के लिए टैप करें';

  @override
  String get pathSheetFromNotification => 'सूचना से खोला गया';

  @override
  String get setSecYours => 'अपने हिसाब से';

  @override
  String get setSecSafe => 'सुरक्षित रखें';

  @override
  String get setSecHelp => 'मदद और अधिक';

  @override
  String get setYourNameRow => 'आपका नाम';

  @override
  String setLookSub(String theme, String size) {
    return '$theme · $size टेक्स्ट साइज़';
  }

  @override
  String setPrefsSub(String language, String currency, String format) {
    return '$language · $currency · $format फ़ॉर्मैट';
  }

  @override
  String get setDrawerNone => 'कोई अतिरिक्त आइकन नहीं';

  @override
  String get setPrivacyPinOn => 'Cards PIN चालू';

  @override
  String setLastBackupAgo(String ago) {
    return 'पिछला बैकअप $ago';
  }

  @override
  String get setNoBackupYet => 'अभी कोई बैकअप नहीं';

  @override
  String get setNoBackupSub => 'अपना डेटा सुरक्षित रखने के लिए अभी बैकअप लें';

  @override
  String get setOn => 'चालू';

  @override
  String get setOff => 'बंद';

  @override
  String get setHelpTitle => 'मदद';

  @override
  String get setHelpSub => 'ऐप ट्यूटोरियल, फ़ीडबैक भेजें';

  @override
  String get setActivitySub => 'आने वाले इवेंट, मनी स्टोरी आर्काइव';

  @override
  String setVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get setBottomNav => 'नीचे का नेविगेशन';

  @override
  String get setNavStandard => 'स्टैंडर्ड';

  @override
  String get setNavFloating => 'फ़्लोटिंग';

  @override
  String get setMoreLayout => 'More टैब लेआउट';

  @override
  String get setMoreLayoutSub => 'सरल सूची या हीरो लेआउट';

  @override
  String get setLayoutHero => 'हीरो';

  @override
  String get setSecHomeAnalytics => 'होम और एनालिटिक्स';

  @override
  String get setHomeWidgets => 'होम विजेट';

  @override
  String get setAnalyticsWidgets => 'एनालिटिक्स विजेट';

  @override
  String setWidgetsOn(String count) {
    return '$count चालू · क्रम बदलने के लिए खींचें';
  }

  @override
  String get setGallerySub => 'आपके फ़ोन की होम स्क्रीन पर Kuber';

  @override
  String get setSecShortcuts => 'शॉर्टकट';

  @override
  String get setQuickActions => 'त्वरित क्रियाएँ';

  @override
  String get setQuickActionsSub => 'शॉर्टकट के लिए टैब को देर तक दबाएँ';

  @override
  String get setAddMenu => 'ऐड मेन्यू';

  @override
  String get setAddMenuSub => 'त्वरित एंट्री के लिए + को देर तक दबाएँ';

  @override
  String get setSecMoney => 'भाषा और पैसा';

  @override
  String get setCurrencySub => 'राशि पर दिखने वाला चिह्न';

  @override
  String get setNumberFormat => 'नंबर फ़ॉर्मैट';

  @override
  String get setNumLakh => 'लाख';

  @override
  String get setNumMillion => 'मिलियन';

  @override
  String get setShowCode => 'मुद्रा कोड दिखाएँ';

  @override
  String setShowCodeSub(String withCode, String withSymbol) {
    return '$withSymbol की जगह $withCode';
  }

  @override
  String get setDefaultAccount => 'डिफ़ॉल्ट खाता';

  @override
  String get setDefaultAccountSub => 'Quick Add में पहले चुना जाता है';

  @override
  String get setSecGestures => 'जेस्चर';

  @override
  String get setSwipe => 'हॉरिज़ॉन्टल स्वाइप';

  @override
  String get setSwipeSub => 'टैब बदलने के लिए बाएँ या दाएँ स्वाइप करें';

  @override
  String get setPrivacyMode => 'प्राइवेसी मोड';

  @override
  String get setPrivacyModeSub => 'बैलेंस और राशियाँ छिपाएँ';

  @override
  String get setAppLock => 'ऐप लॉक';

  @override
  String get setAppLockSub => 'Kuber खोलने पर फ़िंगरप्रिंट या चेहरा माँगें';

  @override
  String get setAppLockNoFp => 'इस फ़ोन पर फ़िंगरप्रिंट या चेहरा चाहिए';

  @override
  String get setCardsFp => 'फ़िंगरप्रिंट से अनलॉक करें';

  @override
  String get setCardsFpSub => 'केवल Kuber Cards के लिए';

  @override
  String get setCardsFpNone => 'इस फ़ोन पर सेट नहीं है';

  @override
  String get setCardsFpSearch => 'फ़िंगरप्रिंट से Kuber Cards अनलॉक करें';

  @override
  String get setCardsPinRow => 'Cards PIN';

  @override
  String get setCardsPinRowSub => 'चालू · PIN बदलें';

  @override
  String get setCardsPinSearch => 'Kuber Cards PIN';

  @override
  String get setNotesLock => 'Notes के लिए ऐप लॉक ज़रूरी करें';

  @override
  String get setNotesLockOn => 'Notes खोलने पर फ़िंगरप्रिंट या चेहरा माँगें';

  @override
  String get setNotesLockOff => 'पहले ऐप लॉक चालू करें';

  @override
  String get setLocksInfo =>
      'ऐप लॉक और Kuber Cards अनलॉक अलग हैं। एक बदलने से दूसरा नहीं बदलता।';

  @override
  String get setLocksTitle => 'दो अलग लॉक';

  @override
  String get setLocksApp =>
      'हर बार Kuber खोलने पर आपका फ़िंगरप्रिंट या चेहरा माँगता है।';

  @override
  String get setLocksCards =>
      'का अपना लॉक है: आपका Cards PIN, और यहाँ चालू करने पर फ़िंगरप्रिंट। यह ऐप लॉक बंद होने पर भी काम करता है।';

  @override
  String get setLocksNeither => 'एक को चालू या बंद करने से दूसरा नहीं बदलता।';

  @override
  String get setGotIt => 'समझ गया';

  @override
  String get setNoFp =>
      'इस फ़ोन पर फ़िंगरप्रिंट या फ़ेस अनलॉक सेट नहीं है। आपका Kuber Cards PIN फिर भी काम करता है।';

  @override
  String get setNoFpOpen => 'फ़ोन सेटिंग्स खोलें';

  @override
  String get setDrawerBody =>
      'Kuber Cards, Notes या Reminders को अपने फ़ोन की ऐप सूची में अलग आइकन दें। हर आइकन सीधे उसी फ़ीचर को खोलता है।';

  @override
  String get setDrawerPreview => 'आपकी ऐप सूची में पूर्वावलोकन';

  @override
  String get setDrawerRowSub => 'ऐप सूची में अलग आइकन';

  @override
  String get setLastBackup => 'पिछला बैकअप';

  @override
  String get setBackupNow => 'अभी बैकअप लें';

  @override
  String get setSecBackup => 'बैकअप';

  @override
  String get setAutoBackups => 'ऑटोमैटिक बैकअप';

  @override
  String get setRestoreSub => 'इस फ़ोन का डेटा बदलें';

  @override
  String get setSecImport => 'इम्पोर्ट और एक्सपोर्ट';

  @override
  String get setImportCsvSub => 'स्प्रेडशीट से लेन-देन लाएँ';

  @override
  String get setImportKuber => 'Kuber फ़ाइल इम्पोर्ट करें';

  @override
  String get setImportKuberSub => 'Kuber से एक्सपोर्ट की गई JSON फ़ाइल';

  @override
  String get setExport => 'डेटा एक्सपोर्ट करें';

  @override
  String get setExportSub => 'सब कुछ JSON फ़ाइल में सहेजें';

  @override
  String get setSecDanger => 'खतरे का क्षेत्र';

  @override
  String get setClear => 'सारा डेटा मिटाएँ';

  @override
  String get setClearSub =>
      'इस फ़ोन पर सब कुछ मिटा देता है। वापस नहीं लाया जा सकता।';

  @override
  String get setMockData => 'प्रयोगात्मक डेटा उत्पन्न करें';

  @override
  String get setNotifOffBody => 'रिमाइंडर और अलर्ट आप तक नहीं पहुँचेंगे।';

  @override
  String get setTurnOn => 'चालू करें';

  @override
  String get setNotifAllowedShort => 'फ़ोन सेटिंग्स में अनुमति है';

  @override
  String get setSecSends => 'Kuber क्या भेजता है';

  @override
  String get setNotifEmiSub => 'जब भुगतान दर्ज होता है';

  @override
  String get setNotifBudgetSub => 'बजट पर तय की गई सीमाओं पर';

  @override
  String get setNotifBackupSub => 'जब ऑटोमैटिक बैकअप विफल हो';

  @override
  String get setNotifInboxSub => 'हाल के अलर्ट और रिमाइंडर';

  @override
  String get setAppTutorial => 'ऐप ट्यूटोरियल';

  @override
  String get setAppTutorialSub => 'गाइडेड टूर दोबारा देखें';

  @override
  String get setSendFeedback => 'फ़ीडबैक भेजें';

  @override
  String get setSendFeedbackSub => 'बताएँ क्या ठीक करना या जोड़ना है';

  @override
  String get setUpcoming => 'आने वाले इवेंट';

  @override
  String get setUpcomingSub => 'आने वाला सब कुछ, एक जगह';

  @override
  String get setStories => 'मनी स्टोरी आर्काइव';

  @override
  String get proCardTry => 'Kuber Pro आज़माएँ';

  @override
  String get proCardTrySub =>
      'हर फ़ीचर अनलॉक करें। एक बार भुगतान, कोई खाता नहीं।';

  @override
  String proCardActive(String date) {
    return '$date से सक्रिय। धन्यवाद!';
  }

  @override
  String get proCardMonthly => 'मासिक';

  @override
  String get proCardYearly => 'वार्षिक';

  @override
  String get proCardLifetime => 'लाइफ़टाइम';

  @override
  String get proCardPromo => 'प्रोमो';

  @override
  String get proCardPromoForever => 'लाइफ़टाइम मुफ़्त। धन्यवाद!';

  @override
  String proCardPromoUntil(String date) {
    return '$date तक मुफ़्त';
  }

  @override
  String get searchHint => 'More में खोजें';

  @override
  String get searchAll => 'सभी';

  @override
  String get searchFeatures => 'फ़ीचर';

  @override
  String get searchLoan => 'लोन';

  @override
  String get searchInvestment => 'निवेश';

  @override
  String get searchReminder => 'रिमाइंडर';

  @override
  String get searchYouLent => 'आपने उधार दिया';

  @override
  String get searchYouBorrowed => 'आपने उधार लिया';

  @override
  String get searchSettled => 'चुकता';

  @override
  String searchDue(String date) {
    return '$date तक देय';
  }

  @override
  String searchEdited(String date) {
    return '$date को बदला';
  }

  @override
  String searchEveryDay(String amount) {
    return '$amount हर दिन';
  }

  @override
  String searchEveryWeek(String amount) {
    return '$amount हर हफ़्ते';
  }

  @override
  String searchEveryMonth(String amount) {
    return '$amount हर महीने';
  }

  @override
  String searchEveryYear(String amount) {
    return '$amount हर साल';
  }

  @override
  String searchSeeAll(String count) {
    return 'सभी $count देखें';
  }

  @override
  String searchMatches(String words) {
    return 'मेल: $words';
  }

  @override
  String get searchRecent => 'हाल के';

  @override
  String get searchClear => 'मिटाएँ';

  @override
  String get searchTry => 'यह खोजकर देखें';

  @override
  String get searchTryDark => 'डार्क मोड';

  @override
  String get searchTryBackup => 'बैकअप';

  @override
  String get searchTryEmi => 'EMI कैलकुलेटर';

  @override
  String searchNoResults(String query) {
    return '“$query” के लिए कुछ नहीं मिला';
  }

  @override
  String get searchNoResultsBody =>
      'खोज More के नाम और शीर्षक देखती है: सेटिंग्स, खाते, कैटेगरी, टैग, मनी प्लान, लोग, कार्ड, नोट्स और टूल। छोटा शब्द आज़माएँ।';

  @override
  String searchShorter(String word) {
    return '“$word” खोजें';
  }

  @override
  String get searchTransaction => 'कोई लेन-देन ढूँढ रहे हैं?';

  @override
  String get searchInHistory => 'History में खोजें';

  @override
  String get searchLoading => 'आपके खाते, लोन और बाकी में देख रहे हैं';

  @override
  String get searchPrivateNote =>
      'Kuber Cards और Notes सिर्फ़ नाम और शीर्षक से मिलते हैं। कार्ड नंबर और नोट का टेक्स्ट कभी नहीं खोजा जाता।';

  @override
  String get setKwFeedback => 'फ़ीडबैक समस्या सुझाव संपर्क';

  @override
  String get setKwExpressive => 'रंग चमकीला';

  @override
  String get setKwPureBlack => 'डार्क काला थीम';

  @override
  String searchTagSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लेन-देन',
    );
    return 'टैग · $_temp0';
  }

  @override
  String get msLoansInterestCalc => 'ब्याज की गणना';

  @override
  String msLoansInterestCalcValue(String method) {
    return 'ब्याज की गणना: $method';
  }

  @override
  String get msLoansMethodMonthly => 'मासिक';

  @override
  String get msLoansMethodDaily => 'दैनिक';

  @override
  String get msLoansMethodMonthlySub =>
      'सालाना दर को 12 से भाग, हर महीने एक जैसा';

  @override
  String get msLoansMethodDailySub =>
      'पिछली EMI से असली दिनों के हिसाब से, ज़्यादातर बैंकों की तरह';

  @override
  String get msLoansLastEmi => 'आखिरी EMI';

  @override
  String get msLoansMethodRecorded =>
      'जो EMI आप दर्ज कर चुके हैं, वे वैसी ही रहेंगी। सिर्फ़ आगे वाली बदलेंगी।';

  @override
  String msLoansMethodSwitch(String method) {
    return '$method पर बदलें';
  }

  @override
  String get msLoansDailyHint =>
      'हो सकता है आपका बैंक ब्याज दिनों के हिसाब से लेता हो।';

  @override
  String get msInfoMethodLine =>
      'मासिक: सालाना दर को 12 से भाग देकर हर महीने लिया जाता है, इसलिए हर महीना एक जैसा पड़ता है।\n\nदैनिक: पिछली EMI से असली दिनों का ब्याज, सालाना दर को 365 से भाग देकर। 31 दिन का महीना थोड़ा ज़्यादा और फ़रवरी थोड़ा कम पड़ता है। साल भर में दोनों लगभग बराबर रहते हैं।\n\nज़्यादातर भारतीय बैंक दैनिक इस्तेमाल करते हैं। अगर आपका स्टेटमेंट Kuber से मेल नहीं खाता, तो इसे आज़माएँ।';

  @override
  String get msInfoMethodRow1 => 'मासिक, कोई भी महीना';

  @override
  String get msInfoMethodRow2 => 'दैनिक, 31 दिन का महीना';

  @override
  String get msInfoMethodRow3 => 'दैनिक, फ़रवरी';

  @override
  String msInfoMethodSentence(String amount) {
    return '$amount पर 9% सालाना ब्याज:';
  }

  @override
  String get deleteLoanAction => 'लोन हटाएँ';

  @override
  String get saveFileFailed =>
      'फ़ाइल सेव नहीं हो सकी। कोई दूसरा फ़ोल्डर चुनें।';

  @override
  String get saveFileShareFailed =>
      'फ़ाइल शेयर नहीं हो सकी। फिर से कोशिश करें।';

  @override
  String get saveFileCsvNoViews =>
      'CSV बैकअप में सेव किए गए व्यू शामिल नहीं होते। उन्हें रखने के लिए JSON बैकअप इस्तेमाल करें।';

  @override
  String get historyMenuAdvanced => 'कस्टम डैशबोर्ड';

  @override
  String filterSelectedN(int n) {
    return '· $n चुने गए';
  }

  @override
  String get filterSearchCategories => 'श्रेणियाँ खोजें';

  @override
  String get filterSearchTags => 'टैग खोजें';

  @override
  String filterNoMatch(String section, String text) {
    return '“$text” से कोई $section मेल नहीं खाता';
  }

  @override
  String filterTryAdvanced(String link) {
    return 'AND / OR फ़िल्टर चाहिए? $link आज़माएँ';
  }

  @override
  String get setSecProfile => 'प्रोफ़ाइल';

  @override
  String get setSecAbout => 'जानकारी';

  @override
  String get setSecPermissions => 'अनुमतियाँ';

  @override
  String get menuAdvancedHistory => 'कस्टम डैशबोर्ड';

  @override
  String get menuAdvancedHistoryDesc =>
      'हर लेन-देन को फ़िल्टर, ग्रुप और चार्ट करें';

  @override
  String get rateTitle => 'कुबेर पसंद आ रहा है?';

  @override
  String get rateBody =>
      'कुबेर को एक अकेला व्यक्ति बनाता और चलाता है। Play Store पर एक छोटी सी रेटिंग से दूसरे लोगों को यह ऐप मिलता है, और मैं आपके माँगे हुए फ़ीचर बनाता रह पाता हूँ। इसमें एक मिनट से भी कम लगता है।';

  @override
  String get rateCta => 'Play Store पर रेट करें';

  @override
  String get rateRefer => 'रेफ़र करें';

  @override
  String get rateLater => 'बाद में';

  @override
  String get rateNever => 'यह दोबारा न दिखाएँ';

  @override
  String get ahdGateHeadline =>
      'हर लेन-देन को फ़िल्टर करें, ग्रुप करें और चार्ट बनाएँ';

  @override
  String get ahdGatePill => 'Kuber Pro';

  @override
  String get ahdGateB1 => 'और, या और नहीं से फ़िल्टर जोड़ें';

  @override
  String get ahdGateB2 =>
      'कैटेगरी, खाता, टैग, महीने और अन्य के हिसाब से ग्रुप करें';

  @override
  String get ahdGateB3 => 'कुल राशि और चार्ट जो आपके फ़िल्टर के साथ बदलते हैं';

  @override
  String get ahdGateB4 => 'व्यू सेव करें और नतीजे CSV में एक्सपोर्ट करें';

  @override
  String get ahdGateCta => 'Kuber Pro देखें';

  @override
  String get ahdGateSample => 'नमूना डेटा';

  @override
  String get ahdGateSheetHeadline => 'कस्टम डैशबोर्ड एक Kuber Pro फ़ीचर है';

  @override
  String get ahdGateSheetBody =>
      'Kuber Pro के साथ अपने सभी लेन-देन पर कोई भी फ़िल्टर बनाएँ, नतीजों को ग्रुप करें और चार्ट में देखें, व्यू सेव करें और उन्हें CSV में एक्सपोर्ट करें।';

  @override
  String get ahdTitle => 'कस्टम डैशबोर्ड';

  @override
  String get ahdMenuSaved => 'सेव किए गए व्यू';

  @override
  String ahdSavedN(int n) {
    return '$n सेव';
  }

  @override
  String get ahdMenuSave => 'यह व्यू सेव करें';

  @override
  String get ahdMenuExport => 'नतीजे एक्सपोर्ट करें (CSV)';

  @override
  String ahdTxnN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n लेन-देन',
      one: '$n लेन-देन',
    );
    return '$_temp0';
  }

  @override
  String get ahdMenuClear => 'सब हटाएँ';

  @override
  String get ahdMenuHelp => 'यह पेज कैसे काम करता है';

  @override
  String get ahdFilter => 'फ़िल्टर';

  @override
  String get ahdGroup => 'ग्रुप';

  @override
  String get ahdSort => 'क्रम';

  @override
  String get ahdSaved => 'सेव किए';

  @override
  String get ahdSavedEdited => 'सेव किया · बदला गया';

  @override
  String get ahdNone => 'कोई नहीं';

  @override
  String get ahdClearAll => 'सब हटाएँ';

  @override
  String get ahdClearTitle => 'फ़िल्टर, ग्रुप, क्रम और चार्ट हटाएँ?';

  @override
  String get ahdClearBody => 'सेव किए गए व्यू नहीं बदलेंगे।';

  @override
  String get ahdStartLine =>
      'शुरू करने के लिए फ़िल्टर या ग्रुप चुनें, या कोई सेव किया हुआ व्यू खोलें।';

  @override
  String get ahdAddFilter => 'फ़िल्टर जोड़ें';

  @override
  String get ahdAddFilterSub => 'कैटेगरी, राशि, तारीख़ और अन्य';

  @override
  String get ahdGroupBy => 'ग्रुप करें';

  @override
  String get ahdGroupBySub => 'कैटेगरी, खाता, महीना और अन्य';

  @override
  String get ahdOpenSaved => 'सेव किए खोलें';

  @override
  String ahdSavedViewsN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेव किए व्यू',
      one: '$n सेव किया व्यू',
    );
    return '$_temp0';
  }

  @override
  String get ahdNothingSaved => 'अभी कुछ सेव नहीं है';

  @override
  String get ahdTryOne => 'इनमें से आज़माएँ';

  @override
  String get ahdEx1 => 'इस साल ₹500 से ऊपर खाना';

  @override
  String get ahdEx2 => 'बिना टैग वाले खर्च';

  @override
  String get ahdEx3 => '2026 में यात्रा, महीने के हिसाब से';

  @override
  String get ahdYourSaved => 'आपके सेव किए व्यू';

  @override
  String get ahdCategory => 'कैटेगरी';

  @override
  String get ahdAccount => 'खाता';

  @override
  String get ahdTag => 'टैग';

  @override
  String get ahdType => 'प्रकार';

  @override
  String get ahdSource => 'स्रोत';

  @override
  String get ahdMonth => 'महीना';

  @override
  String get ahdYear => 'साल';

  @override
  String get ahdDate => 'तारीख़';

  @override
  String get ahdAmount => 'राशि';

  @override
  String get ahdTotal => 'कुल';

  @override
  String get ahdCount => 'गिनती';

  @override
  String get ahdName => 'नाम';

  @override
  String get ahdAverage => 'औसत';

  @override
  String get ahdSortTxns => 'लेन-देन';

  @override
  String get ahdSortGroups => 'ग्रुप';

  @override
  String get ahdNewest => 'नए पहले';

  @override
  String get ahdOldest => 'पुराने पहले';

  @override
  String get ahdHighest => 'ज़्यादा पहले';

  @override
  String get ahdLowest => 'कम पहले';

  @override
  String get ahdAtoZ => 'अ से ज्ञ';

  @override
  String get ahdZtoA => 'ज्ञ से अ';

  @override
  String get ahdGroupHelp =>
      'रुझान देखने के लिए महीने या साल से ग्रुप करें। दिन के हिसाब से ग्रुप नहीं होता; इसके लिए तारीख़ से क्रम लगाएँ।';

  @override
  String get ahdInfoGroup1 =>
      'मेल खाते लेन-देन को ग्रुप में रखता है और हर ग्रुप की एक पंक्ति में गिनती, कुल और हिस्सा दिखाता है। किसी ग्रुप पर टैप करके उसके लेन-देन देखें।';

  @override
  String get ahdInfoGroup2 =>
      'महीना और साल समय के साथ रुझान दिखाते हैं। 2 टैग वाला लेन-देन दोनों टैग ग्रुप में गिना जाता है।';

  @override
  String get ahdInfoSort1 =>
      'बिना ग्रुप के, लेन-देन को तारीख़, राशि, कैटेगरी या खाते से क्रम में लगाएँ। ग्रुप के साथ, ग्रुप को कुल, गिनती या नाम से क्रम में लगाएँ।';

  @override
  String get ahdInfoSort2 =>
      'ग्रुप की शीट के अंदर लेन-देन हमेशा नए से पुराने क्रम में होते हैं।';

  @override
  String get ahdInfoChart1 =>
      '4 चार्ट तक जोड़ें। हर चार्ट आपके फ़िल्टर का पालन करता है और नतीजों को अपने तरीके से बाँटता है।';

  @override
  String get ahdInfoChart2 =>
      'श्रेणियों, खातों, टैग, प्रकार या स्रोत की तुलना के लिए डोनट या बार चुनें। महीने या साल के रुझान के लिए लाइन चुनें। किसी हिस्से पर टैप करें, उसका मान दिखेगा, फिर लेन-देन देखें।';

  @override
  String get ahdInfoSaved1 =>
      'सेव किया गया व्यू पूरा पेज याद रखता है: फ़िल्टर, ग्रुप, क्रम, हर चार्ट अपने प्रकार, बँटवारे, माप और जगह के साथ, और KPI कार्ड।';

  @override
  String get ahdInfoSaved2 =>
      'सेव किए गए व्यू में बदलाव करें तो उसे अपडेट करने के लिए बदलाव सेव करें चुनें, या दोनों रखने के लिए नए के रूप में सेव करें। सेव किए गए व्यू आपके JSON बैकअप में शामिल हैं।';

  @override
  String get ahdInfoKpi =>
      'चुनें कि ऊपर कौन-से आँकड़े दिखें और उन्हें खींचकर क्रम बदलें। सेव किए गए व्यू यह चुनाव याद रखते हैं।';

  @override
  String get ahdKpiTransactions => 'लेन-देन';

  @override
  String get ahdKpiIncome => 'आय';

  @override
  String get ahdKpiExpense => 'खर्च';

  @override
  String get ahdKpiNet => 'शुद्ध';

  @override
  String get ahdKpiAverage => 'औसत';

  @override
  String get ahdKpiAttachments => 'अटैचमेंट';

  @override
  String get ahdKpiLargest => 'सबसे बड़ा';

  @override
  String get ahdKpiEdit => 'बदलें';

  @override
  String get ahdKpiSheetTitle => 'KPI कार्ड';

  @override
  String get ahdKpiSheetDesc =>
      'चुनें कि ऊपर क्या दिखे। क्रम बदलने के लिए खींचें।';

  @override
  String get ahdKpiSheetNote => 'सेव किए गए व्यू यह चुनाव याद रखते हैं।';

  @override
  String get ahdReset => 'रीसेट';

  @override
  String get ahdAddChartEmpty => 'चार्ट जोड़ें';

  @override
  String get ahdAddChartHint => 'डोनट, बार या लाइन';

  @override
  String ahdAddChartN(int n) {
    return 'चार्ट जोड़ें · 4 में से $n';
  }

  @override
  String get ahdChartsFull => '4 में से 4 चार्ट। नया जोड़ने के लिए एक हटाएँ।';

  @override
  String get ahdMoveUp => 'ऊपर ले जाएँ';

  @override
  String get ahdMoveDown => 'नीचे ले जाएँ';

  @override
  String get ahdRemove => 'हटाएँ';

  @override
  String get ahdChartRemoved => 'चार्ट हटाया गया';

  @override
  String get ahdUndo => 'पूर्ववत';

  @override
  String get ahdDonut => 'डोनट';

  @override
  String get ahdBars => 'बार';

  @override
  String get ahdLine => 'लाइन';

  @override
  String ahdCardTitle(String measure, String split) {
    return '$split के हिसाब से $measure';
  }

  @override
  String ahdCardSub(String type, String count) {
    return '$type · $count';
  }

  @override
  String get ahdStLine => 'लाइन के लिए कम से कम 2 महीनों का डेटा चाहिए।';

  @override
  String get ahdStNoTags => 'इन नतीजों में कोई टैग नहीं है।';

  @override
  String get ahdStNoAccounts => 'इन नतीजों में कोई खाता नहीं है।';

  @override
  String get ahdStNoCategories => 'इन नतीजों में कोई कैटेगरी नहीं है।';

  @override
  String get ahdStNothing => 'इन नतीजों में बाँटने के लिए कुछ नहीं है।';

  @override
  String get ahdStWrongCombo =>
      'लाइन चार्ट महीने या साल के हिसाब से काम करते हैं। बँटवारा या चार्ट का प्रकार बदलें।';

  @override
  String get ahdSplitByMonth => 'महीने से बाँटें';

  @override
  String get ahdChangeChart => 'चार्ट बदलें';

  @override
  String get ahdStNoResults => 'इस फ़िल्टर से कोई लेन-देन मेल नहीं खाता।';

  @override
  String get ahdBuilderAdd => 'चार्ट जोड़ें';

  @override
  String get ahdBuilderEdit => 'चार्ट बदलें';

  @override
  String get ahdChartType => 'चार्ट का प्रकार';

  @override
  String get ahdSplitBy => 'इससे बाँटें';

  @override
  String get ahdShow => 'दिखाएँ';

  @override
  String get ahdCurrentGroup => 'मौजूदा ग्रुप';

  @override
  String get ahdUpdateChart => 'चार्ट अपडेट करें';

  @override
  String get ahdRemoveChart => 'चार्ट हटाएँ';

  @override
  String get ahdBlkNoTags => 'इन नतीजों में कोई टैग नहीं';

  @override
  String get ahdBlkOneAccount => 'इन नतीजों में सिर्फ़ एक खाता';

  @override
  String get ahdBlkOneType => 'इन नतीजों में सिर्फ़ एक प्रकार';

  @override
  String get ahdBlkOneSource => 'इन नतीजों में सिर्फ़ एक स्रोत';

  @override
  String get ahdBlkOneCategory => 'इन नतीजों में सिर्फ़ एक कैटेगरी';

  @override
  String get ahdBlkOneMonth => 'सारे नतीजे एक ही महीने के हैं';

  @override
  String get ahdBlkOneYear => 'सारे नतीजे एक ही साल के हैं';

  @override
  String get ahdTagNote =>
      'एक से ज़्यादा टैग वाले लेन-देन हर टैग ग्रुप में दिखते हैं, इसलिए कुल राशि असली कुल से ज़्यादा हो सकती है।';

  @override
  String get ahdLoadMore => 'और लोड करें';

  @override
  String get ahdEmptyTitle => 'कोई लेन-देन मेल नहीं खाता';

  @override
  String get ahdEmptyBody =>
      'इस फ़ोन पर इन सबसे कुछ भी मेल नहीं खाता। कम राशि आज़माएँ या कोई फ़िल्टर हटाएँ।';

  @override
  String get ahdErrorTitle => 'नतीजे लोड नहीं हो सके';

  @override
  String get ahdErrorBody =>
      'आपके लेन-देन पढ़ते समय कुछ गड़बड़ हुई। आपका डेटा सुरक्षित है और कुछ नहीं बदला।';

  @override
  String get ahdTryAgain => 'फिर कोशिश करें';

  @override
  String get ahdGsTotal => 'कुल';

  @override
  String get ahdGsLargest => 'सबसे बड़ा';

  @override
  String ahdChanged(String name) {
    return 'आपने $name बदला';
  }

  @override
  String get ahdChFilter => 'फ़िल्टर बदला';

  @override
  String get ahdChGroup => 'ग्रुप बदला';

  @override
  String get ahdChSort => 'क्रम बदला';

  @override
  String get ahdChKpis => 'KPI कार्ड बदले';

  @override
  String get ahdChAdded => 'चार्ट जोड़ा';

  @override
  String get ahdChRemoved => 'चार्ट हटाया';

  @override
  String get ahdChMoved => 'चार्ट की जगह बदली';

  @override
  String get ahdChEdited => 'चार्ट बदला';

  @override
  String get ahdSaveAsNew => 'नए के रूप में सेव करें';

  @override
  String get ahdSaveChanges => 'बदलाव सेव करें';

  @override
  String ahdUpdated(String name) {
    return '$name अपडेट हुआ';
  }

  @override
  String get ahdSaveTitle => 'यह व्यू सेव करें';

  @override
  String get ahdNameHint => 'इस व्यू को एक नाम दें';

  @override
  String ahdNameTaken(String name) {
    return '$name नाम का व्यू पहले से है';
  }

  @override
  String ahdSumFilters(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़िल्टर',
      one: '$n फ़िल्टर',
    );
    return '$_temp0';
  }

  @override
  String ahdSumGrouped(String group) {
    return '$group से ग्रुप किया';
  }

  @override
  String ahdSumSorted(String field) {
    return '$field से क्रम में';
  }

  @override
  String ahdSumCharts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चार्ट',
      one: '$n चार्ट',
    );
    return '$_temp0';
  }

  @override
  String get ahdSumEmpty => 'अभी कुछ तय नहीं है';

  @override
  String get ahdWhatSaved => 'क्या सेव होगा';

  @override
  String get ahdWsFilter => 'फ़िल्टर';

  @override
  String get ahdWsGroup => 'ग्रुप';

  @override
  String get ahdWsSort => 'क्रम';

  @override
  String get ahdWsCharts => 'चार्ट';

  @override
  String get ahdWsKpis => 'KPI कार्ड';

  @override
  String get ahdNotSet => 'तय नहीं';

  @override
  String ahdKpisShown(int n) {
    return '$n दिखेंगे';
  }

  @override
  String get ahdBackupNote => 'आपके JSON बैकअप में शामिल।';

  @override
  String ahdSavedSnack(String name) {
    return '$name के नाम से सेव हुआ';
  }

  @override
  String get ahdSavedTitle => 'सेव किए गए व्यू';

  @override
  String get ahdSavedEmptyTitle => 'अभी कोई व्यू सेव नहीं है';

  @override
  String get ahdSavedEmptyBody =>
      'फ़िल्टर, ग्रुप या चार्ट सेट करें, फिर मेनू में यह व्यू सेव करें चुनें।';

  @override
  String get ahdRename => 'नाम बदलें';

  @override
  String get ahdRenameTitle => 'व्यू का नाम बदलें';

  @override
  String ahdDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get ahdDeleteBody =>
      'इससे सिर्फ़ सेव किया हुआ व्यू हटेगा। आपके लेन-देन जैसे हैं वैसे रहेंगे।';

  @override
  String get ahdExportTitle => 'नतीजे एक्सपोर्ट करें';

  @override
  String get ahdExportFilter => 'आपका मौजूदा फ़िल्टर';

  @override
  String get ahdExportNoFilter => 'कोई फ़िल्टर नहीं';

  @override
  String ahdExportNote(String n) {
    return 'ठीक यही $n लेन-देन, History CSV एक्सपोर्ट वाले कॉलम में। ग्रुप और चार्ट एक्सपोर्ट नहीं होते।';
  }

  @override
  String get ahdExportSave => 'फ़ोल्डर में सेव करें';

  @override
  String get ahdExportShare => 'शेयर करें';

  @override
  String get ahdExportSaved => 'फ़ाइल सेव हुई';

  @override
  String get ahdExportFailed => 'फ़ाइल नहीं बन सकी। कुछ नहीं बदला।';

  @override
  String get ahdHelpTitle => 'यह पेज कैसे काम करता है';

  @override
  String get ahdHelpFilter =>
      'क्या देखना है यह चुनने के लिए फ़िल्टर पर टैप करें: कैटेगरी, राशि, तारीख़ें और अन्य।';

  @override
  String get ahdHelpGroup =>
      'नतीजों को कैटेगरी, खाते, टैग, महीने और अन्य के हिसाब से पंक्तियों में रखता है।';

  @override
  String get ahdHelpSort => 'लेन-देन या ग्रुप का क्रम बदलता है।';

  @override
  String get ahdHelpCharts =>
      '4 चार्ट तक जोड़ें। हर चार्ट आपके फ़िल्टर के साथ चलता है। किसी हिस्से पर टैप करके खोलें।';

  @override
  String get ahdHelpSaved =>
      'पूरा पेज सेव करता है ताकि आप उसे एक टैप में दोबारा खोल सकें।';

  @override
  String get ahdCharts => 'चार्ट';

  @override
  String get ahdInfoOpen => 'इस बारे में';

  @override
  String loanSplitNotice(int n) {
    return '$n EMI आपके लोन शेड्यूल से मेल नहीं खातीं।';
  }

  @override
  String get loanSplitNoticeSub =>
      'इनमें ब्याज और मूलधन का बंटवारा गलत है। चुकाई गई रकम सही है।';

  @override
  String get loanSplitFix => 'ठीक करें';

  @override
  String get loanFixTitle => 'EMI बंटवारा ठीक करें';

  @override
  String loanFixCount(int n) {
    return '$n EMI';
  }

  @override
  String loanFixRange(String from, String to) {
    return '$from से $to';
  }

  @override
  String get loanFixNow => 'अभी';

  @override
  String get loanFixAfter => 'ठीक करने के बाद';

  @override
  String get loanFixInterest => 'ब्याज';

  @override
  String get loanFixPrincipal => 'मूलधन';

  @override
  String get loanFixTotalPaid => 'कुल भुगतान';

  @override
  String get loanFixSame => 'वही';

  @override
  String loanFixKept(int n) {
    return 'आपकी बदली हुई EMI जैसी हैं वैसी रहेंगी ($n रखी गईं)';
  }

  @override
  String loanFixInfo(String amount) {
    return 'सिर्फ ब्याज और मूलधन का बंटवारा बदलता है। रकम, तारीखें और खाते वही रहते हैं। बकाया राशि $amount हो जाएगी।';
  }

  @override
  String get loanFixing => 'ठीक हो रहा है';

  @override
  String loanFixedSnack(int n, String amount) {
    return '$n EMI ठीक की गईं। बकाया राशि अब $amount है।';
  }

  @override
  String get loanFixUndo => 'पूर्ववत करें';

  @override
  String get loanRecheck => 'EMI बंटवारा दोबारा जांचें';

  @override
  String loanAllMatch(int n) {
    return 'सब कुछ मेल खाता है। सभी $n EMI आपके लोन शेड्यूल के अनुसार हैं।';
  }

  @override
  String get loanFixLonger =>
      'बाद के हिस्से जोड़े गए और EMI वही रखी गई, इसलिए आपका लोन लंबा हो गया।';

  @override
  String get historyMenuAdvancedSub => 'AND / OR फ़िल्टर, ग्रुप, चार्ट';

  @override
  String get ahqFieldType => 'प्रकार';

  @override
  String get ahqFieldAmount => 'राशि';

  @override
  String get ahqFieldCategory => 'श्रेणी';

  @override
  String get ahqFieldAccount => 'खाता';

  @override
  String get ahqFieldTag => 'टैग';

  @override
  String get ahqFieldDate => 'तारीख';

  @override
  String get ahqFieldWords => 'शब्द';

  @override
  String get ahqFieldHas => 'शामिल';

  @override
  String get ahqFieldSource => 'स्रोत';

  @override
  String get ahqFieldSubType => 'तरह';

  @override
  String get ahqTypeExpense => 'खर्च';

  @override
  String get ahqTypeIncome => 'आय';

  @override
  String get ahqTypeTransfer => 'ट्रांसफर';

  @override
  String get ahqSourceManual => 'आपने खुद डाला';

  @override
  String get ahqSourceSms => 'SMS';

  @override
  String get ahqSourceQuickAdd => 'Quick Add';

  @override
  String get ahqSourceRecurring => 'आवर्ती';

  @override
  String get ahqSourceImport => 'इंपोर्ट';

  @override
  String get ahqHasAttachment => 'अटैचमेंट';

  @override
  String get ahqHasNote => 'नोट';

  @override
  String get ahqSubLoanRepayment => 'लोन चुकौती';

  @override
  String get ahqSubInvestment => 'निवेश';

  @override
  String get ahqSubSavings => 'बचत';

  @override
  String get ahqSubLent => 'उधार दिया';

  @override
  String get ahqSubBorrowed => 'उधार लिया';

  @override
  String get ahqSubInvestmentReturn => 'निवेश से रिटर्न';

  @override
  String get ahqSubLoanReceived => 'लोन मिला';

  @override
  String get ahqSubLoanDisbursement => 'लोन वितरण';

  @override
  String get ahqOr => 'या';

  @override
  String get ahqNone => 'कोई नहीं';

  @override
  String ahqRange(String from, String to) {
    return '$from से $to';
  }

  @override
  String ahqAmountOver(String amount) {
    return '$amount से ज़्यादा';
  }

  @override
  String ahqAmountUnder(String amount) {
    return '$amount से कम';
  }

  @override
  String ahqAmountOrMore(String amount) {
    return '$amount या ज़्यादा';
  }

  @override
  String ahqAmountOrLess(String amount) {
    return '$amount या कम';
  }

  @override
  String get ahqDateThisMonth => 'इस महीने';

  @override
  String get ahqDateLastMonth => 'पिछले महीने';

  @override
  String get ahqDateThisYear => 'इस साल';

  @override
  String get ahqDateLastYear => 'पिछले साल';

  @override
  String ahqDateLastDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पिछले $n दिन',
      one: 'पिछला दिन',
    );
    return '$_temp0';
  }

  @override
  String ahqDateAfter(String date) {
    return '$date के बाद';
  }

  @override
  String ahqDateBefore(String date) {
    return '$date से पहले';
  }

  @override
  String ahqDateFrom(String date) {
    return '$date से';
  }

  @override
  String ahqDateUntil(String date) {
    return '$date तक';
  }

  @override
  String get ahqRbTransactions => 'लेनदेन';

  @override
  String get ahqRbExpenses => 'खर्च';

  @override
  String get ahqRbIncome => 'आय';

  @override
  String get ahqRbTransfers => 'ट्रांसफर';

  @override
  String ahqRbAmountIs(String amount) {
    return '$amount का';
  }

  @override
  String ahqRbIn(String names) {
    return '$names में';
  }

  @override
  String ahqRbNotIn(String names) {
    return '$names में नहीं';
  }

  @override
  String ahqRbFrom(String names) {
    return '$names से';
  }

  @override
  String ahqRbNotFrom(String names) {
    return '$names से नहीं';
  }

  @override
  String ahqRbTagged(String tags) {
    return '$tags टैग वाले';
  }

  @override
  String ahqRbNotTagged(String tags) {
    return '$tags टैग वाले नहीं';
  }

  @override
  String get ahqRbNoTags => 'बिना टैग के';

  @override
  String get ahqRbHasTags => 'टैग के साथ';

  @override
  String get ahqRbWithAttachment => 'अटैचमेंट के साथ';

  @override
  String get ahqRbWithoutAttachment => 'बिना अटैचमेंट के';

  @override
  String get ahqRbWithNote => 'नोट के साथ';

  @override
  String get ahqRbWithoutNote => 'बिना नोट के';

  @override
  String get ahqRbSms => 'SMS से';

  @override
  String get ahqRbManual => 'आपने खुद डाले';

  @override
  String get ahqRbQuickAdd => 'Quick Add से';

  @override
  String get ahqRbRecurring => 'आवर्ती से';

  @override
  String get ahqRbImported => 'इंपोर्ट किए हुए';

  @override
  String ahqRbNot(String text) {
    return '$text नहीं';
  }

  @override
  String ahqRbWords(String text) {
    return 'शीर्षक या नोट में “$text” वाले';
  }

  @override
  String ahqRbNoWords(String text) {
    return 'शीर्षक या नोट में “$text” के बिना';
  }

  @override
  String ahqRbKind(String kind) {
    return 'जो $kind हैं';
  }

  @override
  String ahqRbDateIn(String date) {
    return '$date में';
  }

  @override
  String ahqRbDateOn(String date) {
    return '$date को';
  }

  @override
  String ahqRbDateRange(String date) {
    return '$date से';
  }

  @override
  String ahqRbNotGroup(String text) {
    return 'नहीं ($text)';
  }

  @override
  String get ahqErrCloseBracket => 'बंद करने वाला ब्रैकेट नहीं है';

  @override
  String ahqErrCloseBracketAfter(String token) {
    return 'बंद करने वाला ब्रैकेट नहीं है। $token के बाद ) जोड़ें।';
  }

  @override
  String get ahqErrOpenBracket => 'खोलने वाला ब्रैकेट नहीं है';

  @override
  String ahqErrField(String name, String suggestion) {
    return 'अज्ञात फ़ील्ड “$name”। क्या आपका मतलब $suggestion था?';
  }

  @override
  String ahqErrFieldPlain(String name) {
    return 'अज्ञात फ़ील्ड “$name”।';
  }

  @override
  String get ahqErrAmount => 'राशि में संख्या चाहिए, जैसे amount:>500';

  @override
  String get ahqErrDate =>
      'तारीख में साल, महीना या दिन चाहिए, जैसे date:2026-03';

  @override
  String ahqErrValue(String field, String name) {
    return '“$name” नाम का कोई $field नहीं';
  }

  @override
  String ahqErrValueDid(String field, String name, String suggestion) {
    return '“$name” नाम का कोई $field नहीं। क्या आपका मतलब $suggestion था?';
  }

  @override
  String get ahqErrOr => 'OR के दोनों तरफ कुछ होना चाहिए।';

  @override
  String get ahqErrEmptyGroup => 'ब्रैकेट के बीच एक फ़िल्टर जोड़ें।';

  @override
  String ahqErrBadToken(String text) {
    return '“$text” समझ नहीं आया।';
  }

  @override
  String get ahqUntagged => 'बिना टैग';

  @override
  String get ahqNoCategory => 'कोई श्रेणी नहीं';

  @override
  String get ahqOther => 'अन्य';

  @override
  String get ahqUnknown => 'अज्ञात';

  @override
  String get ahfTitle => 'फ़िल्टर';

  @override
  String get ahfNoFilters => 'अभी कोई फ़िल्टर नहीं';

  @override
  String get ahfFilterOne => 'फ़िल्टर';

  @override
  String get ahfFilterMany => 'फ़िल्टर';

  @override
  String get ahfClearAll => 'सब हटाएँ';

  @override
  String get ahfCleared => 'फ़िल्टर हटा दिए गए';

  @override
  String get ahfUndo => 'पूर्ववत करें';

  @override
  String get ahfPlaceholder => 'फ़िल्टर लिखें या कोई फ़ील्ड चुनें';

  @override
  String get ahfPlaceholderFocused => 'फ़ील्ड लिखें, जैसे category';

  @override
  String get ahfImplicitNote =>
      '\"and\" को \"or\" से पहले पढ़ा जाता है। धारीदार बॉक्स दिखाता है कि ऐप इसे कैसे जोड़ता है। बदलने के लिए ब्रैकेट लगाएँ।';

  @override
  String get ahfAddFilter => 'फ़िल्टर जोड़ें';

  @override
  String get ahfPlainWords => 'आसान शब्दों में';

  @override
  String get ahfTryOne => 'एक आज़माएँ';

  @override
  String get ahfExFood => 'इस साल ₹500 से ज़्यादा का खाना';

  @override
  String get ahfExAttachment => 'अटैचमेंट वाले';

  @override
  String get ahfExUntagged => 'बिना टैग के खर्च';

  @override
  String get ahfExCard => 'पिछले महीने के कार्ड खर्च';

  @override
  String ahfShowN(int n) {
    return '$n लेन-देन दिखाएँ';
  }

  @override
  String get ahfShowCounting => 'लेन-देन दिखाएँ';

  @override
  String get ahfNoMatch => 'कोई लेन-देन मेल नहीं खाता';

  @override
  String get ahfDone => 'हो गया';

  @override
  String get ahfHintType => 'खर्च, आय या ट्रांसफ़र';

  @override
  String get ahfHintAmount => 'इतने से ज़्यादा, कम या बीच की रकम';

  @override
  String get ahfHintCategory => 'आपकी श्रेणियाँ';

  @override
  String get ahfHintAccount => 'पैसा कहाँ गया';

  @override
  String get ahfHintTag => 'आपके टैग, या बिना टैग';

  @override
  String get ahfHintDate => 'इस महीने, कोई साल या कोई भी अवधि';

  @override
  String get ahfHintHas => 'अटैचमेंट या नोट';

  @override
  String get ahfHintSource => 'हाथ से, SMS, Quick Add और बहुत कुछ';

  @override
  String get ahfHintWords => 'शीर्षक या नोट में शब्द';

  @override
  String get ahfFilterBy => 'इसके अनुसार फ़िल्टर';

  @override
  String get ahfIs => 'है';

  @override
  String get ahfIsNot => 'नहीं है';

  @override
  String get ahfAddFilterBtn => 'फ़िल्टर जोड़ें';

  @override
  String ahfAddFilterN(int n) {
    return 'फ़िल्टर जोड़ें · $n चुने गए';
  }

  @override
  String get ahfPickMany =>
      'किसी भी एक से मेल खाने के लिए एक से ज़्यादा चुनें।';

  @override
  String get ahfOver => 'से ज़्यादा';

  @override
  String get ahfUnder => 'से कम';

  @override
  String get ahfBetween => 'के बीच';

  @override
  String get ahfAmountIs => 'बराबर';

  @override
  String get ahfAmountNote => 'प्लस या माइनस चिह्न के बिना रकम।';

  @override
  String get ahfFrom => 'से';

  @override
  String get ahfTo => 'तक';

  @override
  String get ahfSearchCategories => 'श्रेणियाँ खोजें';

  @override
  String get ahfSearchAccounts => 'खाते खोजें';

  @override
  String get ahfSearchTags => 'टैग खोजें';

  @override
  String get ahfHasNoTags => 'बिना टैग वाले';

  @override
  String get ahfNothingFound => 'कुछ नहीं मिला';

  @override
  String get ahfDateQuick => 'जल्दी';

  @override
  String get ahfDateLast30 => 'पिछले 30 दिन';

  @override
  String get ahfDateMonthYear => 'कोई महीना या साल';

  @override
  String ahfAllOfYear(String year) {
    return '$year पूरा';
  }

  @override
  String get ahfDateCustom => 'अपनी अवधि';

  @override
  String get ahfDateCustomHint => 'शुरू और अंत की तारीख चुनें';

  @override
  String get ahfSrcNote =>
      'आवर्ती में लोन की EMI शामिल है। इंपोर्ट का मतलब CSV या Kuber फ़ाइल है।';

  @override
  String get ahfWordsNote =>
      'शीर्षक और नोट में खोजता है। अक्षरों का छोटा-बड़ा होना मायने नहीं रखता।';

  @override
  String get ahfWordsHint => 'जैसे swiggy';

  @override
  String get ahfTypeItLike => 'ऐसे लिखें';

  @override
  String get ahfInfo1 =>
      'बॉक्स में लिखें, या उसके नीचे से कोई फ़ील्ड चुनें। दोनों उसी बॉक्स में, कर्सर वाली जगह पर जुड़ते हैं।';

  @override
  String get ahfInfo2 =>
      'दो फ़िल्टर के बीच and पर टैप करके उसे or बनाएँ। रंगीन बॉक्स दिखाता है कि क्या साथ जाता है।';

  @override
  String get ahfInfo3 =>
      'बार में ( ), and, or और not हैं। ब्रैकेट बॉक्स के अंदर बॉक्स की तरह दिखते हैं।';

  @override
  String get ahfHowTitle => 'फ़िल्टर कैसे लिखें';

  @override
  String get ahfSyn1 => 'एक फ़ील्ड और एक मान';

  @override
  String get ahfSyn2 => 'दोनों में से कोई एक: food या travel';

  @override
  String get ahfSyn3 =>
      'इतने से ज़्यादा। कम के लिए < और बीच के लिए 500..2000 लिखें';

  @override
  String get ahfSyn4 => 'साल, महीना या दिन';

  @override
  String get ahfSyn5 => 'शीर्षक या नोट में शब्द';

  @override
  String get ahfSyn6 =>
      'दोनों, या कोई एक। \"and\" को \"or\" से पहले पढ़ा जाता है';

  @override
  String get ahfSyn7 => 'फ़िल्टर को साथ जोड़ें';

  @override
  String get ahfSyn8 => 'इन्हें छोड़ें। आप -tag:trip भी लिख सकते हैं';

  @override
  String get ahfDiscardTitle => 'बदलाव छोड़ें?';

  @override
  String get ahfDiscardBody => 'फ़िल्टर में आपके बदलाव लागू नहीं हुए हैं।';

  @override
  String get ahfKeepEditing => 'संपादन जारी रखें';

  @override
  String get ahfDiscard => 'छोड़ें';

  @override
  String ahfTokenSemantics(String text) {
    return '$text, बदलने के लिए दो बार टैप करें';
  }

  @override
  String ahfTokenInvalidSemantics(String text) {
    return '$text, मान्य नहीं है, बदलने के लिए दो बार टैप करें';
  }

  @override
  String ahfJoinerSemantics(String word, String other) {
    return '$word, $other करने के लिए दो बार टैप करें';
  }

  @override
  String ahfBoxSemantics(int n) {
    return '$n फ़िल्टर का समूह';
  }

  @override
  String get ahfBracketOpenSemantics => 'खुला ब्रैकेट';

  @override
  String get ahfBracketCloseSemantics => 'बंद ब्रैकेट';

  @override
  String get ahfGhostBracketSemantics => 'बंद ब्रैकेट यहाँ लगेगा';

  @override
  String get ahfOpOpenSemantics => 'ब्रैकेट खोलें';

  @override
  String get ahfOpCloseSemantics => 'ब्रैकेट बंद करें';

  @override
  String get ahfHideKeyboard => 'कीबोर्ड छिपाएँ';

  @override
  String ahfCountSemantics(int n) {
    return '$n फ़िल्टर';
  }

  @override
  String get ahdViewTxns => 'लेन-देन देखें';

  @override
  String ahdOfTotal(String pct) {
    return 'कुल का $pct';
  }

  @override
  String get ahfSugFields => 'फ़ील्ड';

  @override
  String get ahfSugValues => 'मान';

  @override
  String get ahfSugCategories => 'आपकी श्रेणियाँ';

  @override
  String get ahfSugAccounts => 'आपके खाते';

  @override
  String get ahfSugTags => 'आपके टैग';

  @override
  String get ahfKindField => 'फ़ील्ड';

  @override
  String get ahfKindValue => 'मान';

  @override
  String ahfSugWords(String q) {
    return 'शीर्षक और नोट में \"$q\" खोजें';
  }

  @override
  String get ahfHowUse => 'कैसे इस्तेमाल करें';

  @override
  String get ahfSynEq => ': और = दोनों चलते हैं';

  @override
  String get ahfHowCompare => 'राशि और तारीख की तुलना';

  @override
  String get ahfSynGt => '500 से ज़्यादा';

  @override
  String get ahfSynLt => '500 से कम';

  @override
  String get ahfSynGte => '500 या ज़्यादा';

  @override
  String get ahfSynLte => '500 या कम';

  @override
  String get ahfSynExact => 'ठीक 500';

  @override
  String get ahfSynRange => '500 से 2,000 के बीच';

  @override
  String get ahfSynDateAfter => 'मार्च 2026 के बाद';

  @override
  String get ahfHowCombine => 'फ़िल्टर जोड़ें';

  @override
  String get ahfSynAnd => 'दोनों मिलने चाहिए। स्पेस का मतलब भी and है';

  @override
  String get ahfSynOr => 'कोई एक मिल जाए';

  @override
  String get ahfSynBrackets => 'ब्रैकेट पहले पढ़े जाते हैं';

  @override
  String get ahfSynOrder =>
      '\"and\" को \"or\" से पहले पढ़ा जाता है: a and b or c का मतलब (a and b) or c';

  @override
  String get ahfHowFields => 'इस्तेमाल होने वाले फ़ील्ड';

  @override
  String get ahfHowBasics => 'बुनियादी बातें';

  @override
  String get ahdStartFresh => 'नए सिरे से शुरू करें';

  @override
  String get ahdStartedFresh => 'नया डैशबोर्ड शुरू हुआ';

  @override
  String ahExCatOver(String category, String amount) {
    return 'इस साल $amount से ऊपर $category';
  }

  @override
  String ahExCatByMonth(String category, String year) {
    return '$year में $category, महीने के हिसाब से';
  }

  @override
  String get acctSecCards => 'क्रेडिट कार्ड';

  @override
  String get acctSecOther => 'अन्य';

  @override
  String get ahdDay => 'दिन';

  @override
  String get ahdChartHeatmap => 'हीटमैप';

  @override
  String get ahdChartStacked => 'स्टैक्ड बार';

  @override
  String get ahdChartLines => 'लाइनें';

  @override
  String get ahdCompare => 'तुलना करें';

  @override
  String get ahdCompareNone => 'कोई नहीं';

  @override
  String get ahdCompareHint =>
      '3 तक चुनें। बार इन्हें महीने के हिसाब से एक के ऊपर एक दिखाते हैं, लाइन हर एक की अलग लाइन बनाती है।';

  @override
  String get ahdHeatmapNote => 'हर दिन का एक खाना। गहरा मतलब ज़्यादा।';

  @override
  String get ahdLess => 'कम';

  @override
  String get ahdMore => 'ज़्यादा';

  @override
  String pathSheetShowRemaining(String n) {
    return 'बाकी $n पेज दिखाएं';
  }

  @override
  String get pathSheetShowFewer => 'कम पेज दिखाएं';

  @override
  String get pathSheetExpand => 'फैलाएं';

  @override
  String get pathSheetCollapse => 'समेटें';

  @override
  String get motionTitle => 'एनिमेशन';

  @override
  String get motionSubtitle =>
      'टैप, स्वाइप या कुछ खोलते समय कुबेर कितना हिलता-डुलता है';

  @override
  String get motionPreviewHint =>
      'इस स्तर को महसूस करने के लिए कार्ड पर टैप करें';

  @override
  String get motionAuto => 'ऑटो';

  @override
  String get motionExpressive => 'जीवंत';

  @override
  String get motionSubtle => 'हल्का';

  @override
  String get motionOff => 'बंद';

  @override
  String get motionAutoExpressive => 'इस फ़ोन पर जीवंत स्तर इस्तेमाल हो रहा है';

  @override
  String get motionAutoSubtle =>
      'हल्का स्तर इस्तेमाल हो रहा है: इस फ़ोन में 4 GB से कम RAM है';

  @override
  String get motionAutoOff =>
      'बंद स्तर इस्तेमाल हो रहा है: एनिमेशन हटाएँ चालू है';

  @override
  String get motionExpressiveDesc => 'लचीला और सहज। पूरा अनुभव।';

  @override
  String get motionSubtleDesc => 'छोटे फ़ेड और हल्की हलचल। कोई उछाल नहीं।';

  @override
  String get motionOffDesc =>
      'कोई हलचल नहीं। चीज़ें तेज़ फ़ेड के साथ बदलती हैं।';

  @override
  String get motionPhoneNote =>
      'आपके फ़ोन की सेटिंग में एनिमेशन हटाएँ चालू है, इसलिए कुबेर बंद स्तर इस्तेमाल करता है।';

  @override
  String get motionOpenPhoneSettings => 'फ़ोन सेटिंग खोलें';

  @override
  String motionValueAuto(String level) {
    return 'ऑटो ($level)';
  }

  @override
  String get motionValuePhone => 'बंद (फ़ोन की सेटिंग)';

  @override
  String get hapticsTitle => 'हैप्टिक';

  @override
  String get hapticsSub => 'टॉगल और देर तक दबाने पर वाइब्रेट करें';

  @override
  String get setKwMotion => 'एनिमेशन गति हलचल उछाल फ़ेड animation motion';

  @override
  String get setKwHaptics =>
      'हैप्टिक वाइब्रेशन कंपन फ़ीडबैक स्पर्श haptics vibration';

  @override
  String get txnSourceLoans => 'लोन से अपने आप दर्ज';

  @override
  String get txnSourceInvestments => 'निवेश से अपने आप दर्ज';

  @override
  String get txnSourceRecurring => 'आवर्ती भुगतान से अपने आप दर्ज';

  @override
  String get txnSourceDeletedLoan => 'हटाए गए लोन से अपने आप दर्ज';

  @override
  String get txnSourceDeletedInvestment => 'हटाए गए निवेश से अपने आप दर्ज';

  @override
  String get txnSourceDeletedRecurring =>
      'हटाए गए आवर्ती भुगतान से अपने आप दर्ज';

  @override
  String txnSourceLink(String name) {
    return '$name से';
  }

  @override
  String balLabelNet(String month) {
    return '$month · शुद्ध';
  }

  @override
  String balLabelExpense(String month) {
    return '$month · खर्च';
  }

  @override
  String balLabelIncome(String month) {
    return '$month · आय';
  }

  @override
  String balCmpSpendMore(String amount) {
    return 'पिछले महीने से $amount ज़्यादा खर्च';
  }

  @override
  String balCmpSpendLess(String amount) {
    return 'पिछले महीने से $amount कम खर्च';
  }

  @override
  String balCmpEarnMore(String amount) {
    return 'पिछले महीने से $amount ज़्यादा कमाई';
  }

  @override
  String balCmpEarnLess(String amount) {
    return 'पिछले महीने से $amount कम कमाई';
  }

  @override
  String get balCmpSame => 'पिछले महीने जितना ही';

  @override
  String get balCmpFirst => 'Kuber में पहला महीना';

  @override
  String get balCmpNoEarnLast => 'पिछले महीने कोई कमाई नहीं';

  @override
  String get balCmpNoSpendLast => 'पिछले महीने कोई खर्च नहीं';

  @override
  String balA11yShowExpense(String amount) {
    return 'खर्च दिखाएँ, $amount';
  }

  @override
  String balA11yShowIncome(String amount) {
    return 'आय दिखाएँ, $amount';
  }

  @override
  String get chartTitle => 'आय और खर्च';

  @override
  String get chartPeriod6m => '6M';

  @override
  String get chartPeriod1y => '1Y';

  @override
  String get chartPeriod6mSub => 'पिछले 6 महीने';

  @override
  String get chartPeriod1ySub => 'पिछले 12 महीने';

  @override
  String get chartModeBar => 'बार';

  @override
  String get chartModeLine => 'लाइन';

  @override
  String get chartLegendOrder => 'बड़ी रकम ऊपर';

  @override
  String chartTipSoFar(String monthYear) {
    return '$monthYear · अब तक';
  }

  @override
  String get chartTipSaved => 'बचत';

  @override
  String get chartTipOverspent => 'ज़्यादा खर्च';

  @override
  String chartTipPace(String amount) {
    return 'इस रफ़्तार से: $amount खर्च';
  }

  @override
  String get chartTipNoData => 'कोई आय या खर्च नहीं';

  @override
  String get chartEmptyTitle => 'अभी तक कोई आय या खर्च नहीं';

  @override
  String get chartEmptyBody =>
      'लेनदेन जोड़ने पर महीने यहाँ दिखेंगे। ट्रांसफ़र गिने नहीं जाते।';

  @override
  String get chartSingle =>
      'अभी सिर्फ़ एक महीना है। पुराने महीने यहाँ दिखेंगे।';

  @override
  String chartA11yColumn(
    String month,
    String income,
    String expense,
    String kind,
    String amount,
  ) {
    return '$month: आय $income, खर्च $expense, $kind $amount';
  }

  @override
  String chartA11yNoData(String month) {
    return '$month: कोई आय या खर्च नहीं';
  }

  @override
  String chartA11yOne(String month, String series, String amount) {
    return '$month: $series $amount';
  }

  @override
  String get chartBucketDay => 'दिन';

  @override
  String get chartBucketWeek => 'सप्ताह';

  @override
  String get chartBucketMonth => 'महीना';

  @override
  String get chartBucketQuarter => 'तिमाही';

  @override
  String get chartBucketYear => 'साल';

  @override
  String get trialRem3Title => 'आपके Pro ट्रायल के 3 दिन बचे हैं';

  @override
  String trialRem3NotifBody(String weekday, String date) {
    return 'आपका ट्रायल $weekday, $date को खत्म होगा। कुछ भी डिलीट नहीं होगा। देखें कि आपने अभी क्या नहीं आज़माया।';
  }

  @override
  String get trialLastTitle => 'आपके Pro ट्रायल का आख़िरी दिन';

  @override
  String get trialLastBody =>
      'Pro फीचर आधी रात को मुफ़्त सीमा पर लौट जाएँगे। आपका डेटा जैसा है वैसा रहेगा।';

  @override
  String get trialSheetTitle => '14 दिन के लिए Kuber Pro आपका है';

  @override
  String get trialSheetBody => 'हर Pro फीचर खुला है। भुगतान की ज़रूरत नहीं।';

  @override
  String trialSheetUntil(String date) {
    return '$date तक मुफ़्त';
  }

  @override
  String get trialSheetNote =>
      'ख़त्म होने पर आपका डेटा रहेगा। Pro फीचर अपनी मुफ़्त सीमा पर लौट जाएँगे।';

  @override
  String get trialSheetOffers => 'Kuber Pro में क्या मिलता है';

  @override
  String get trialSheetOffersCollapsed => 'Kuber Pro में क्या मिलता है, बंद';

  @override
  String get trialSheetOffersExpanded => 'Kuber Pro में क्या मिलता है, खुला';

  @override
  String get trialSheetCta => 'देखना शुरू करें';

  @override
  String get trialSheetSeePro => 'Kuber Pro देखें';

  @override
  String get trialRestoredTitle => 'आपका Kuber Pro ट्रायल जारी है';

  @override
  String trialRestoredUntil(String n, String date) {
    return '$n दिन बचे · $date तक मुफ़्त';
  }

  @override
  String get trialUsedTitle =>
      'आपका मुफ़्त ट्रायल इस फ़ोन या बैकअप पर पहले ही इस्तेमाल हो चुका है';

  @override
  String get trialUsedBody =>
      'आपका सारा डेटा यहीं है, और Kuber मुफ़्त चलता रहेगा।';

  @override
  String get commonNotNow => 'अभी नहीं';

  @override
  String get trialClaimTitle => '14 दिन का Pro मुफ़्त पाएँ';

  @override
  String get trialClaimBody =>
      'Kuber 7.0 में नया। हर Pro फीचर आज़माएँ। कोई भुगतान नहीं, रद्द करने को कुछ नहीं।';

  @override
  String get trialClaimCta => 'पाएँ';

  @override
  String get proClaimTitle => '14 दिन Pro मुफ़्त आज़माएँ';

  @override
  String get proClaimBody =>
      'सिर्फ़ एक बार, कोई भुगतान नहीं, रद्द करने को कुछ नहीं।';

  @override
  String get proClaimCta => '14 दिन का Pro मुफ़्त पाएँ';

  @override
  String get proOrPlan => 'या कोई प्लान चुनें';

  @override
  String trialBadge(String n) {
    return 'Pro ट्रायल · $n दिन बचे';
  }

  @override
  String get trialBadgeLast => 'Pro ट्रायल · आख़िरी दिन';

  @override
  String trialSuggOverline(String n) {
    return 'Pro ट्रायल · 10 में से $n आज़माए';
  }

  @override
  String get trialSuggSeeAll => 'सभी देखें';

  @override
  String get trialDismiss => 'हटाएँ';

  @override
  String get checklistTitle => 'Kuber Pro आज़माएँ';

  @override
  String checklistSub(String n, String d) {
    return '10 में से $n आज़माए · $d दिन बचे';
  }

  @override
  String get checklistHint => 'इस्तेमाल करते ही हर एक अपने आप टिक हो जाता है।';

  @override
  String checklistTried(String what) {
    return 'आज़माया · $what';
  }

  @override
  String checklistWhere(String place) {
    return '$place में';
  }

  @override
  String get checklistTry => 'आज़माएँ';

  @override
  String proTrialStatus(String n) {
    return 'Pro ट्रायल · $n दिन बचे';
  }

  @override
  String proTrialEnds(String date, String time) {
    return '$date, $time को ख़त्म';
  }

  @override
  String proTrialTried(String n) {
    return 'आपने 10 में से $n Pro फीचर आज़माए';
  }

  @override
  String get proKeepTitle => 'ट्रायल के बाद Pro रखें';

  @override
  String proKeepBody(String date) {
    return 'अभी या $date से पहले कभी भी प्लान चुनें। ख़रीदते ही Pro शुरू होता है और बचा ट्रायल वहीं ख़त्म हो जाता है।';
  }

  @override
  String proKeepCta(String plan, String price) {
    return 'Pro रखें · $plan $price';
  }

  @override
  String get proKeepNote =>
      'Google Play द्वारा प्रबंधित। प्लान चुने बिना कुछ चार्ज नहीं होता।';

  @override
  String get trialFeatAsk => 'Ask Kuber';

  @override
  String get trialFeatSms => 'SMS से इम्पोर्ट';

  @override
  String get trialFeatDash => 'कस्टम डैशबोर्ड';

  @override
  String get trialFeatRem => 'रिमाइंडर';

  @override
  String get trialFeatTheme => 'हर थीम';

  @override
  String get trialFeatNotes => 'Kuber नोट्स';

  @override
  String get trialFeatAdv => 'एडवांस्ड एनालिटिक्स';

  @override
  String get trialFeatBackup => 'ऑटोमैटिक बैकअप';

  @override
  String get trialFeatCards => 'Kuber कार्ड';

  @override
  String get trialFeatCurrency => 'मल्टी-करेंसी';

  @override
  String get trialPlaceHome => 'होम';

  @override
  String get trialPlaceHistory => 'इतिहास';

  @override
  String get trialPlaceAnalytics => 'एनालिटिक्स';

  @override
  String get trialPlaceMore => 'और';

  @override
  String get trialPlaceSettings => 'सेटिंग्स';

  @override
  String get trialPlaceAccounts => 'खाते';

  @override
  String get trialPlaceLook => 'लुक और फ़ील';

  @override
  String get trialUsedAsk => 'सवाल पूछा';

  @override
  String get trialUsedSms => 'SMS इम्पोर्ट हुए';

  @override
  String get trialUsedDash => 'डैशबोर्ड बनाया';

  @override
  String get trialUsedRem => 'रिमाइंडर लगाया';

  @override
  String get trialUsedTheme => 'थीम लगाई';

  @override
  String get trialUsedNotes => 'नोट लिखा';

  @override
  String get trialUsedAdv => 'खोला';

  @override
  String get trialUsedBackup => 'बैकअप बना';

  @override
  String get trialUsedCards => 'कार्ड जोड़ा';

  @override
  String get trialUsedCurrency => 'करेंसी जोड़ी';

  @override
  String get trialSuggAskTitle => 'Ask Kuber से कुछ भी पूछें';

  @override
  String get trialSuggAskBody =>
      'अपने ख़र्च के बारे में सीधी भाषा में, जितनी बार चाहें पूछें।';

  @override
  String get trialSuggAskCta => 'पूछें';

  @override
  String get trialSuggSmsTitle => 'अपने बैंक SMS इम्पोर्ट करें';

  @override
  String get trialSuggSmsBody =>
      'Pro इस फ़ोन के हर बैंक SMS को पढ़ता है, बिना साप्ताहिक सीमा के।';

  @override
  String get trialSuggSmsCta => 'अभी इम्पोर्ट करें';

  @override
  String get trialSuggDashTitle => 'डैशबोर्ड बनाएँ';

  @override
  String get trialSuggDashBody =>
      'अपने पसंदीदा चार्ट चुनें और उन्हें एक पेज पर रखें।';

  @override
  String get trialSuggDashCta => 'एक बनाएँ';

  @override
  String get trialSuggRemTitle => 'बिल रिमाइंडर लगाएँ';

  @override
  String get trialSuggRemBody =>
      'किराया, EMI और बिल की तारीख़ से पहले याद दिलाया जाएगा।';

  @override
  String get trialSuggRemCta => 'एक लगाएँ';

  @override
  String get trialSuggThemeTitle => 'नई थीम आज़माएँ';

  @override
  String get trialSuggThemeBody => 'सभी 16 एक्सेंट और हर थीम में से चुनें।';

  @override
  String get trialSuggThemeCta => 'थीम देखें';

  @override
  String get trialSuggNotesTitle => 'Kuber नोट लिखें';

  @override
  String get trialSuggNotesBody =>
      'झटपट जोड़-घटाव और सूचियाँ, नोट की कोई सीमा नहीं।';

  @override
  String get trialSuggNotesCta => 'नया नोट';

  @override
  String get trialSuggAdvTitle => 'एडवांस्ड एनालिटिक्स खोलें';

  @override
  String get trialSuggAdvBody =>
      'ट्रेंड, फ़िल्टर और अपना मनी हेल्थ स्कोर देखें।';

  @override
  String get trialSuggAdvCta => 'खोलें';

  @override
  String get trialSuggBackupTitle => 'ऑटोमैटिक बैकअप चालू करें';

  @override
  String get trialSuggBackupBody =>
      'Kuber हर दिन आपके चुने फ़ोल्डर में बैकअप सहेजता है।';

  @override
  String get trialSuggBackupCta => 'चालू करें';

  @override
  String get trialSuggCardsTitle => 'अपने कार्ड जोड़ें';

  @override
  String get trialSuggCardsBody =>
      'कार्ड की सीमा और बिल की तारीख़ एक जगह रखें। Pro में 2 कार्ड की सीमा नहीं है।';

  @override
  String get trialSuggCardsCta => 'कार्ड जोड़ें';

  @override
  String get trialSuggCurrencyTitle => 'एक और करेंसी जोड़ें';

  @override
  String get trialSuggCurrencyBody =>
      'अपने रुपये वाले खातों के साथ USD या AED खाता भी ट्रैक करें।';

  @override
  String get trialSuggCurrencyCta => 'एक जोड़ें';

  @override
  String trialRem3CardBody(String date, String n) {
    return 'आपका ट्रायल $date को ख़त्म होगा। $n Pro फीचर अभी आज़माने बाक़ी हैं।';
  }

  @override
  String get trialKeepPro => 'Pro रखें';

  @override
  String get trialEndTitle => 'आपका Pro ट्रायल ख़त्म हो गया';

  @override
  String get trialEndBody => '14 दिनों में आपने Pro से यह किया।';

  @override
  String get trialEndStatSms => 'SMS इम्पोर्ट हुए';

  @override
  String get trialEndStatDash => 'डैशबोर्ड बनाए';

  @override
  String get trialEndStatAsk => 'Ask Kuber से पूछे सवाल';

  @override
  String get trialEndStatNotes => 'नोट लिखे';

  @override
  String get trialEndStatRem => 'रिमाइंडर लगाए';

  @override
  String get trialEndStatBackup => 'बैकअप बने';

  @override
  String get trialEndLimits => 'मुफ़्त सीमाओं पर वापसी';

  @override
  String get trialEndKept =>
      'आपके डैशबोर्ड, नोट और इम्पोर्ट किए लेन-देन सब सुरक्षित हैं। Pro लेते ही Pro फीचर फिर चालू हो जाते हैं।';

  @override
  String trialEndCta(String plan, String price) {
    return 'Pro लें · $plan $price';
  }

  @override
  String setProTrialSub(String n, String date) {
    return 'Pro ट्रायल · $n दिन बचे, $date को ख़त्म';
  }

  @override
  String setProEndedSub(String date) {
    return 'मुफ़्त · ट्रायल $date को ख़त्म हुआ';
  }

  @override
  String get proManagePlan => 'प्लान';

  @override
  String get proManagePlanFree => 'मुफ़्त';

  @override
  String get proManageTrial => 'Pro ट्रायल';

  @override
  String get proManageStarted => 'शुरू हुआ';

  @override
  String get proManageEnds => 'ख़त्म';

  @override
  String get proManageEnded => 'ख़त्म हुआ';

  @override
  String get proManageTried => 'आज़माए फीचर';

  @override
  String proManageTriedValue(String n) {
    return '10 में से $n';
  }

  @override
  String get proManageEndedTitle => 'मुफ़्त · ट्रायल ख़त्म';

  @override
  String proManageEndedBody(String date) {
    return 'आपके Pro के 14 दिन $date को ख़त्म हुए।';
  }

  @override
  String get proManageKeep => 'Pro रखें: प्लान देखें';

  @override
  String get proManageGet => 'Pro लें: प्लान देखें';

  @override
  String get chartPeriod7d => '7D';

  @override
  String get chartPeriod7dSub => 'पिछले 7 दिन';

  @override
  String get floatingHeaderTitle => 'फ्लोटिंग हेडर';

  @override
  String get floatingHeaderSubtitle => 'स्क्रॉल करने पर हेडर एक पिल बन जाता है';

  @override
  String get floatingHeaderSwitchOn => 'चालू';

  @override
  String get floatingHeaderSwitchOff =>
      'बंद · हेडर पेज के साथ स्क्रॉल होकर हट जाता है';

  @override
  String get floatingHeaderSection => 'पिल कब दिखाएँ';

  @override
  String get floatingHeaderAlways => 'हमेशा';

  @override
  String get floatingHeaderScrollUp => 'ऊपर स्क्रॉल करने पर';

  @override
  String get floatingHeaderScrollStop => 'स्क्रॉल रुकने पर';

  @override
  String get floatingHeaderOff => 'बंद';

  @override
  String floatingHeaderPreviewLabel(String option) {
    return '$option, हेडर का पूर्वावलोकन';
  }

  @override
  String get setKwFloatingHeader =>
      'फ्लोटिंग हेडर पिल स्टिकी ऊपरी बार स्क्रॉल छिपाएँ floating header pill';

  @override
  String get aboutChangelogTitle => 'बदलावों की सूची';

  @override
  String get aboutChangelogSubtitle => 'हर वर्ज़न में क्या बदला';

  @override
  String get txnFallbackExpense => 'खर्च';

  @override
  String get txnFallbackIncome => 'आय';

  @override
  String get addSetTitle => 'लेन-देन जोड़ना कॉन्फ़िगर करें';

  @override
  String get addSetRow => 'लेन-देन जोड़ें';

  @override
  String get addSetRowSub => 'ऑटोफ़िल और त्वरित राशियाँ';

  @override
  String get addSetSecAutofill => 'ऑटोफ़िल';

  @override
  String get addSetAutofillRow => 'सुझाव से ऑटोफ़िल';

  @override
  String addSetFills(String value) {
    return '$value भरता है';
  }

  @override
  String get addSetOff => 'बंद: सिर्फ़ नाम भरा जाता है';

  @override
  String get addSetAutofillHint => 'नाम लिखते समय पुराना लेन-देन चुनने पर।';

  @override
  String get addSetSheetSub =>
      'पुराना लेन-देन चुनने पर Kuber क्या कॉपी करता है';

  @override
  String get addSetExampleLabel => 'उदाहरण: आप \"Gro\" लिखते हैं और चुनते हैं';

  @override
  String get addSetExampleName => 'साप्ताहिक किराना';

  @override
  String addSetExampleSub(String amount) {
    return '$amount · किराना · नकद · 2 टैग · एक नोट';
  }

  @override
  String get addSetFAmount => 'राशि';

  @override
  String get addSetFCategory => 'श्रेणी';

  @override
  String get addSetFAccount => 'खाता';

  @override
  String get addSetFNote => 'नोट';

  @override
  String get addSetFTags => 'टैग';

  @override
  String get addSetVCategory => 'किराना';

  @override
  String get addSetVAccount => 'नकद';

  @override
  String get addSetVNote => '\"BigBasket, साप्ताहिक ऑर्डर\"';

  @override
  String get addSetVTags => '#घर, #मासिक';

  @override
  String get addSetLeftEmpty => 'खाली रहता है';

  @override
  String get addSetNever =>
      'आपने जो पहले से लिखा है, Kuber उसे कभी नहीं बदलता: राशि और नोट सिर्फ़ खाली होने पर भरे जाते हैं, टैग आपके टैग में जुड़ते हैं।';

  @override
  String get addSetDone => 'हो गया';

  @override
  String get addSetSecQuick => 'त्वरित राशियाँ';

  @override
  String get addSetShowQuick => 'त्वरित राशियाँ दिखाएँ';

  @override
  String get addSetShowQuickSub => 'राशि के नीचे चिप्स जो जोड़ते या घटाते हैं';

  @override
  String get addSetAmounts => 'राशियाँ';

  @override
  String get addSetTapChange => 'बदलने के लिए टैप करें';

  @override
  String get addSetReset => 'डिफ़ॉल्ट पर लौटें';

  @override
  String get addSetQaSub => '+ राशि में जोड़ता है, − घटाता है';

  @override
  String addSetChip(String n) {
    return 'चिप $n';
  }

  @override
  String get addSetQaNote =>
      'पूरे रुपये, 0 से ज़्यादा, हर चिप अलग। ये इसी क्रम में दिखते हैं।';

  @override
  String get addSetErrEmpty => 'राशि दर्ज करें';

  @override
  String addSetErrZero(String zero) {
    return '$zero से ज़्यादा होनी चाहिए';
  }

  @override
  String addSetErrDup(String n) {
    return 'चिप $n में पहले से है';
  }

  @override
  String get addSetSave => 'सहेजें';

  @override
  String get addSetSaved => 'त्वरित राशियाँ सहेजी गईं';

  @override
  String get addSetKw =>
      'लेन-देन जोड़ें ऑटोफ़िल सुझाव भरना त्वरित राशि चिप्स प्लस माइनस नाम फ़ॉर्म डिफ़ॉल्ट add transaction autofill quick amounts';

  @override
  String get addFormNameOptional => 'नाम (वैकल्पिक)';

  @override
  String get addFormConfigure => 'लेन-देन जोड़ना कॉन्फ़िगर करें';

  @override
  String addFormSetBy(String source) {
    return '$source द्वारा तय';
  }

  @override
  String get addFormYouCanChange => 'आप बदल सकते हैं';

  @override
  String linkedPartOf(String name) {
    return '$name का हिस्सा';
  }

  @override
  String get linkedPartOfLedger => 'खाता प्रविष्टि का हिस्सा';

  @override
  String linkedShowIn(String name) {
    return '$name में दिखाएं';
  }

  @override
  String get linkedShowLedger => 'खाता प्रविष्टि दिखाएं';

  @override
  String linkedUpdatedFrom(String source) {
    return '$source से अपडेट हुआ';
  }

  @override
  String linkedSetBy(String source) {
    return '$source द्वारा तय';
  }

  @override
  String get linkedYouCanChange => 'आप बदल सकते हैं';

  @override
  String get linkedTheLedger => 'खाता बही';

  @override
  String linkedWhyChangeTitle(String source) {
    return 'इसे $source में बदलें';
  }

  @override
  String linkedWhyDeleteTitle(String source) {
    return 'इसे $source में हटाएं';
  }

  @override
  String linkedWhyLoan(String name) {
    return 'यह भुगतान $name का है। इसे वहीं बदलें ताकि लोन सही रहे।';
  }

  @override
  String linkedWhyLoanDelete(String name) {
    return 'यह भुगतान $name का है। लोन सही रहे इसलिए इसे वहीं हटाएं या बदलें।';
  }

  @override
  String linkedWhyLent(String name) {
    return 'दिया हुआ यह पैसा $name के साथ की खाता प्रविष्टि का है। इसे वहीं बदलें ताकि $name पर बकाया सही रहे।';
  }

  @override
  String linkedWhyLentDelete(String name) {
    return 'दिया हुआ यह पैसा $name के साथ की खाता प्रविष्टि का है। $name पर बकाया सही रहे इसलिए इसे वहीं हटाएं या बदलें।';
  }

  @override
  String linkedWhyBorrowed(String name) {
    return 'उधार लिया हुआ यह पैसा $name के साथ की खाता प्रविष्टि का है। आपका बकाया सही रहे इसलिए इसे वहीं बदलें।';
  }

  @override
  String linkedWhyBorrowedDelete(String name) {
    return 'उधार लिया हुआ यह पैसा $name के साथ की खाता प्रविष्टि का है। आपका बकाया सही रहे इसलिए इसे वहीं हटाएं या बदलें।';
  }

  @override
  String linkedWhyInvestment(String name) {
    return 'यह योगदान $name का है। निवेश सही रहे इसलिए इसे वहीं बदलें।';
  }

  @override
  String linkedWhyInvestmentDelete(String name) {
    return 'यह योगदान $name का है। निवेश सही रहे इसलिए इसे वहीं हटाएं या बदलें।';
  }

  @override
  String linkedFieldLine(String field) {
    return 'आपने बदलने की कोशिश की: $field। नोट, टैग और अटैचमेंट यहां बदले जा सकते हैं।';
  }

  @override
  String linkedRemovedLoan(String name) {
    return 'यह भुगतान $name से हटा दिया गया';
  }

  @override
  String get linkedRemovedLedger => 'यह प्रविष्टि खाता बही से हटा दी गई';

  @override
  String linkedRemovedInvestment(String name) {
    return 'यह योगदान $name से हटा दिया गया';
  }

  @override
  String linkedSwipe(String source) {
    return '$source से जुड़ा है। इसे वहीं बदलें।';
  }

  @override
  String get linkedShowAction => 'दिखाएं';

  @override
  String linkedBulkSkipped(String m) {
    return '$m जुड़े हुए लेनदेन छोड़े जाएंगे। उन्हें उनके लोन या खाता प्रविष्टि से बदलें।';
  }

  @override
  String linkedBulkDone(String n, String m) {
    return '$n हटाए गए। $m जुड़े हुए लेनदेन छोड़े गए।';
  }

  @override
  String linkedDeleteN(String n) {
    return '$n हटाएं';
  }

  @override
  String get linkedNothingTitle => 'हटाने के लिए कुछ नहीं';

  @override
  String linkedNothingBody(String m) {
    return 'चुने गए सभी $m लेनदेन किसी लोन या खाता बही के हैं। उन्हें वहीं बदलें।';
  }

  @override
  String get linkedWasLoan => 'हटाए गए लोन का हिस्सा था';

  @override
  String get linkedWasInvestment => 'हटाए गए निवेश का हिस्सा था';

  @override
  String get linkedWasLedger => 'हटाई गई खाता प्रविष्टि का हिस्सा था';

  @override
  String get linkedLocked => 'लॉक है';

  @override
  String get linkedRowLabel => 'जुड़ा हुआ';

  @override
  String get wdgAdd => 'जोड़ें';

  @override
  String get wdgViewAll => 'सभी देखें';

  @override
  String get wdgTryAgain => 'फिर कोशिश करें';

  @override
  String get wdgCantLoadLong => 'अभी लोड नहीं हो पा रहा';

  @override
  String get wdgCantLoad => 'लोड नहीं हुआ';

  @override
  String get wdgIncome => 'आय';

  @override
  String get wdgExpense => 'खर्च';

  @override
  String get wdgToday => 'आज';

  @override
  String get wdgYesterday => 'कल';

  @override
  String wdgNetTitle(String month) {
    return '$month का शुद्ध';
  }

  @override
  String get wdgNetWeek => 'इस सप्ताह';

  @override
  String get wdgNetEmpty => 'इस महीने अभी कोई लेनदेन नहीं';

  @override
  String get wdgAcctTitle => 'खाता शेष';

  @override
  String get wdgAcctRemoved => 'यह खाता हटा दिया गया';

  @override
  String get wdgPickOne => 'एक चुनें';

  @override
  String get wdgCreditCard => 'क्रेडिट कार्ड';

  @override
  String wdgOwedLimit(String amount) {
    return 'बकाया · सीमा $amount';
  }

  @override
  String wdgSmsToReview(String n) {
    return '$n देखने बाकी';
  }

  @override
  String get wdgSmsBank => 'बैंक SMS';

  @override
  String get wdgSmsCaughtUp => 'सब देख लिया';

  @override
  String get wdgSmsNone => 'कोई नया बैंक SMS नहीं';

  @override
  String get wdgEventsTitle => 'अगले 30 दिन';

  @override
  String get wdgEventsShort => 'देय';

  @override
  String wdgMore(String n) {
    return '+$n और';
  }

  @override
  String get wdgEventsEmpty => 'अगले 30 दिनों में कुछ देय नहीं';

  @override
  String get wdgAddReminder => 'रिमाइंडर जोड़ें';

  @override
  String get wdgRecentTitle => 'हाल के';

  @override
  String get wdgRecentEmpty => 'आपके लेनदेन यहाँ दिखेंगे';

  @override
  String get wdgAddTxn => 'लेनदेन जोड़ें';

  @override
  String get wdgTrendTitle => 'खर्च का रुझान';

  @override
  String get wdgTrendShort => 'खर्च';

  @override
  String get wdgLast7 => 'पिछले 7 दिन';

  @override
  String get wdgLast4w => 'पिछले 4 सप्ताह';

  @override
  String get wdgLast6m => 'पिछले 6 महीने';

  @override
  String get wdgTrendEmpty => 'रुझान देखने के लिए कुछ लेनदेन जोड़ें';

  @override
  String wdgDonutTitle(String month) {
    return '$month, श्रेणी के अनुसार';
  }

  @override
  String get wdgDonutEmpty => 'इस महीने अभी कोई खर्च नहीं';

  @override
  String get wdgOther => 'अन्य';

  @override
  String wdgBudgetTitle(String month) {
    return 'बजट · $month';
  }

  @override
  String get wdgBudgetEmpty => 'यहाँ ट्रैक करने के लिए बजट सेट करें';

  @override
  String get wdgAddBudget => 'बजट जोड़ें';

  @override
  String get wdgNotesTitle => 'नोट्स';

  @override
  String get wdgAddNote => 'नोट जोड़ें';

  @override
  String get wdgViewAllNotes => 'सभी नोट्स देखें';

  @override
  String get wdgNotesEmpty =>
      'कोई सूची या बँटवारा लिखें। कुबेर पंक्तियों को लेनदेन में बदल सकता है।';

  @override
  String get wdgUntitled => 'बिना शीर्षक का नोट';

  @override
  String get wdgQaAdd => 'जोड़ें';

  @override
  String get wdgQaVoice => 'आवाज़';

  @override
  String get wdgQaRecurring => 'आवर्ती';

  @override
  String get wdgQaLoan => 'ऋण';

  @override
  String get wdgQaInvest => 'निवेश';

  @override
  String get wdgQaLend => 'उधार';

  @override
  String get wdgQaAsk => 'पूछें';

  @override
  String get wdgQaCalc => 'गणना';

  @override
  String get wdgQaNotes => 'नोट्स';

  @override
  String get wdgQaSms => 'SMS';

  @override
  String get wdgSetAdd => 'विजेट जोड़ें';

  @override
  String get wdgSetSave => 'सहेजें';

  @override
  String get wdgSetColours => 'रंग';

  @override
  String get wdgModeApp => 'ऐप का रंग';

  @override
  String get wdgModeWall => 'वॉलपेपर के रंग';

  @override
  String get wdgModeLight => 'हल्का';

  @override
  String get wdgModeDark => 'गहरा';

  @override
  String get wdgSetBackground => 'पृष्ठभूमि';

  @override
  String get wdgSetHide => 'राशि छिपाएँ';

  @override
  String wdgSetHideSub(String mask) {
    return 'इसकी जगह $mask दिखता है';
  }

  @override
  String get wdgSetPeriod => 'अवधि';

  @override
  String get wdgPeriodMonth => 'इस महीने';

  @override
  String get wdgPeriodWeek => 'इस सप्ताह';

  @override
  String get wdgSetAccount => 'खाता';

  @override
  String get wdgSetNoAccounts => 'अभी कोई खाता नहीं';

  @override
  String get wdgSetButtons => 'बटन';

  @override
  String wdgSetButtonsCount(String n) {
    return '8 में से $n';
  }

  @override
  String get wdgSetStartOn => 'शुरुआत';

  @override
  String get wdgSetButtonsHint =>
      '4×1 आकार में पहले चार दिखते हैं; बड़े आकार में आठ तक।';

  @override
  String get wdgBtnAdd => 'लेनदेन जोड़ें';

  @override
  String get wdgBtnVoice => 'आवाज़ से जोड़ें';

  @override
  String get wdgBtnRecurring => 'आवर्ती जोड़ें';

  @override
  String get wdgBtnLoan => 'ऋण जोड़ें';

  @override
  String get wdgBtnInvest => 'निवेश जोड़ें';

  @override
  String get wdgBtnLend => 'उधार देना / लेना';

  @override
  String get wdgBtnAsk => 'कुबेर से पूछें';

  @override
  String get wdgBtnCalc => 'कैलकुलेटर';

  @override
  String get wdgBtnNotes => 'नोट्स';

  @override
  String get wdgBtnSms => 'SMS आयात';

  @override
  String get wdgNameNet => 'मासिक शुद्ध';

  @override
  String get wdgNameAccount => 'खाता शेष';

  @override
  String get wdgNameSms => 'SMS आयात बैज';

  @override
  String get wdgNameEvents => 'आगामी इवेंट';

  @override
  String get wdgNameRecent => 'हाल के लेनदेन';

  @override
  String get wdgNameQuick => 'त्वरित क्रियाएँ';

  @override
  String get wdgNameTrends => 'रुझान';

  @override
  String get wdgNameDonut => 'श्रेणी डोनट';

  @override
  String get wdgNameBudget => 'बजट स्थिति';

  @override
  String get wdgNameNotes => 'नोट्स';

  @override
  String get csvImpCardTitle => 'किसी दूसरे ऐप से आ रहे हैं?';

  @override
  String get csvImpCardDesc =>
      'अब account_type के साथ, ताकि कार्ड और वॉलेट खाते सही आएं';

  @override
  String get csvImpSeeColumns => 'कॉलम देखें';

  @override
  String get csvImpColsTitle => 'टेम्पलेट के कॉलम';

  @override
  String get csvImpRequired => 'ज़रूरी';

  @override
  String get csvImpOptional => 'वैकल्पिक';

  @override
  String get csvImpOptionalNew => 'वैकल्पिक · नया';

  @override
  String get csvImpTransfersTag => 'ट्रांसफर';

  @override
  String get csvImpColsNote =>
      'account_type नए खाते का प्रकार तय करता है। खाली छोड़ें तो Kuber नाम से अंदाज़ा लगाता है (जैसे \"Card\" यानी क्रेडिट कार्ड); अंदाज़े प्रीव्यू में चिह्नित होते हैं।';

  @override
  String get csvImpExDate => '2026-11-28 या 28/11/2026';

  @override
  String get csvImpExType => 'expense, income या transfer';

  @override
  String get csvImpExTags => 'टैग | से अलग';

  @override
  String get csvImpExIds => 'Kuber एक्सपोर्ट में इस्तेमाल';

  @override
  String get csvImpPageTitle => 'CSV से इंपोर्ट';

  @override
  String get csvImpPreviewTitle => 'इंपोर्ट प्रीव्यू';

  @override
  String csvImpNothingSaved(String size) {
    return '$size · अभी कुछ सेव नहीं हुआ';
  }

  @override
  String get csvImpGuessOne =>
      '1 खाते का प्रकार नाम से अंदाज़े से तय हुआ। इंपोर्ट से पहले जाँच लें।';

  @override
  String csvImpGuessMany(String n) {
    return '$n खातों के प्रकार नाम से अंदाज़े से तय हुए। इंपोर्ट से पहले जाँच लें।';
  }

  @override
  String get csvImpSummary => 'सारांश';

  @override
  String get csvImpRowsFound => 'मिली पंक्तियाँ';

  @override
  String get csvImpDateRange => 'तारीख़ की सीमा';

  @override
  String csvImpNExpenses(String n) {
    return '$n खर्च';
  }

  @override
  String csvImpNIncome(String n) {
    return '$n आय';
  }

  @override
  String csvImpNTransfers(String n) {
    return '$n ट्रांसफर';
  }

  @override
  String get csvImpDuplicates => 'संभावित डुप्लिकेट';

  @override
  String get csvImpCategories => 'श्रेणियाँ';

  @override
  String get csvImpTags => 'टैग';

  @override
  String csvImpNExisting(String n) {
    return '$n मौजूद';
  }

  @override
  String csvImpNNew(String n) {
    return '$n नए';
  }

  @override
  String get csvImpNone => 'कोई नहीं';

  @override
  String get csvImpSkipDup => 'संभावित डुप्लिकेट छोड़ें';

  @override
  String get csvImpSkipDupSub => 'सेव किए हुए जैसी ही तारीख़, राशि और खाता';

  @override
  String csvImpAccountsHeader(String n) {
    return 'फ़ाइल के खाते · $n';
  }

  @override
  String get csvImpAccountsHint =>
      'प्रकार बदलने या अपना मौजूदा खाता चुनने के लिए किसी पर टैप करें।';

  @override
  String get csvImpNewAccount => 'नया खाता';

  @override
  String csvImpMatches(String account) {
    return '$account से मेल';
  }

  @override
  String csvImpAccountSub(String rows, String state, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$rows rows · $state',
      one: '1 row · $state',
    );
    return '$_temp0';
  }

  @override
  String get csvImpGuessedPill => 'अंदाज़ा, जाँचें';

  @override
  String get csvImpExistingPill => 'मौजूदा';

  @override
  String csvImpNewCategories(String n) {
    return 'नई श्रेणियाँ · $n';
  }

  @override
  String csvImpImportN(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $n rows',
      one: 'Import 1 row',
    );
    return '$_temp0';
  }

  @override
  String get csvImpFromFile => 'फ़ाइल से';

  @override
  String get csvImpType => 'प्रकार';

  @override
  String get csvImpAddAs => 'इस रूप में जोड़ें';

  @override
  String get csvImpANew => 'एक नया खाता';

  @override
  String csvImpKuberCreates(String name) {
    return 'Kuber \"$name\" बनाएगा';
  }

  @override
  String get csvImpAnExisting => 'मेरा मौजूदा खाता';

  @override
  String get csvImpPickBelow => 'नीचे से चुनें';

  @override
  String get csvImpRowsGoBelow => 'पंक्तियाँ नीचे के खाते में जाएंगी';

  @override
  String get csvImpYourAccounts => 'आपके खाते';

  @override
  String csvImpGuessNote(String word) {
    return 'नाम में \"$word\" देखकर अंदाज़ा लगाया। फ़ाइल में account_type कॉलम नहीं है।';
  }

  @override
  String csvImpGuessNoteBad(String word) {
    return 'नाम में \"$word\" देखकर अंदाज़ा लगाया। account_type की वैल्यू पहचानी नहीं गई।';
  }

  @override
  String get csvImpGuessNoteBank =>
      'नाम से और कुछ पता नहीं चला, इसलिए Kuber ने बैंक खाता मान लिया।';

  @override
  String csvImpNRows(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows',
      one: '1 row',
    );
    return '$_temp0';
  }

  @override
  String get csvImpImporting => 'इंपोर्ट हो रहा है';

  @override
  String csvImpNOfTotal(String n, String total) {
    return '$total में से $n';
  }

  @override
  String csvImpSecondsLeft(String s) {
    return 'करीब $s सेकंड बचे';
  }

  @override
  String get csvImpFewSeconds => 'कुछ सेकंड बचे';

  @override
  String get csvImpImported => 'इंपोर्ट हुए';

  @override
  String get csvImpSkippedDup => 'डुप्लिकेट होने से छोड़े गए';

  @override
  String get csvImpFailed => 'विफल';

  @override
  String get csvImpFailedSoFar => 'अब तक विफल';

  @override
  String get csvImpKeepOpen =>
      'यह पूरा होने तक Kuber खुला रखें। बाहर जाने पर इंपोर्ट रुक जाएगा और वापस आने पर फिर चलेगा।';

  @override
  String get csvImpStop => 'इंपोर्ट रोकें';

  @override
  String get csvImpStopTitle => 'इंपोर्ट रोकें?';

  @override
  String csvImpStopBody(String n, String m, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$n rows are already imported and stay. The other $m are not imported.',
      one:
          '1 row is already imported and stays. The other $m are not imported.',
    );
    return '$_temp0';
  }

  @override
  String get csvImpStopBodyAtomic =>
      'रोकने पर पूरा इंपोर्ट रद्द हो जाएगा। कुछ मिटेगा नहीं और कुछ इंपोर्ट नहीं होगा।';

  @override
  String get csvImpKeepGoing => 'जारी रखें';

  @override
  String get csvImpStopBtn => 'रोकें';

  @override
  String get csvImpResultTitle => 'इंपोर्ट परिणाम';

  @override
  String get csvImpFinished => 'इंपोर्ट पूरा हुआ';

  @override
  String get csvImpAllImported => 'हर पंक्ति इंपोर्ट हो गई।';

  @override
  String csvImpSomeFailed(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$n rows could not be imported. Download them, fix them and import only those.',
      one:
          '1 row could not be imported. Download it, fix it and import only that row.',
    );
    return '$_temp0';
  }

  @override
  String get csvImpOneFailed =>
      '1 पंक्ति इंपोर्ट नहीं हो सकी। उसे डाउनलोड करें, ठीक करें और सिर्फ़ वही इंपोर्ट करें।';

  @override
  String get csvImpNothingImported => 'कुछ भी इंपोर्ट नहीं हुआ';

  @override
  String get csvImpAllFailedBody =>
      'हर पंक्ति में कोई समस्या थी। फ़ाइल में ठीक करके दोबारा कोशिश करें।';

  @override
  String get csvImpStopped => 'इंपोर्ट रोक दिया गया';

  @override
  String csvImpStoppedBody(String n, String m, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows were imported before you stopped. $m were not imported.',
      one: '1 row was imported before you stopped. $m were not imported.',
    );
    return '$_temp0';
  }

  @override
  String get csvImpWhyFailed => 'पंक्तियाँ क्यों विफल हुईं';

  @override
  String csvImpGDate(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: date not recognised',
      one: '1 row: date not recognised',
    );
    return '$_temp0';
  }

  @override
  String csvImpGAmount(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: amount missing or not a number',
      one: '1 row: amount missing or not a number',
    );
    return '$_temp0';
  }

  @override
  String csvImpGType(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: type is not expense, income or transfer',
      one: '1 row: type is not expense, income or transfer',
    );
    return '$_temp0';
  }

  @override
  String csvImpGTransfer(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: transfer is missing an account',
      one: '1 row: transfer is missing an account',
    );
    return '$_temp0';
  }

  @override
  String csvImpGAccountType(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: account type not recognised',
      one: '1 row: account type not recognised',
    );
    return '$_temp0';
  }

  @override
  String csvImpGLayout(String n, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$n rows: file uses a different column layout',
      one: '1 row: file uses a different column layout',
    );
    return '$_temp0';
  }

  @override
  String get csvImpHDate => '2026-11-28 या 28/11/2026 जैसी तारीख़ लिखें';

  @override
  String get csvImpHAmount => 'सिर्फ़ अंक लिखें, जैसे 1240.50';

  @override
  String get csvImpHType => 'इनमें से एक लिखें: expense, income, transfer';

  @override
  String get csvImpHTransfer => 'from_account और to_account भरें';

  @override
  String get csvImpHAccountType =>
      'bank, cash, wallet, credit_card या overdraft लिखें';

  @override
  String csvImpHLayout(String cols) {
    return 'मिले कॉलम: $cols';
  }

  @override
  String get csvImpDownloadFailed => 'विफल पंक्तियाँ डाउनलोड करें';

  @override
  String get csvImpDownloadFailedSub =>
      'मूल कॉलम और failure_reason कॉलम के साथ एक CSV सेव होती है। उन्हें ठीक करें और वह फ़ाइल इंपोर्ट करें; सिर्फ़ वही पंक्तियाँ आएंगी।';

  @override
  String get csvImpSaved => 'kuber_failed_rows.csv सेव हो गई';

  @override
  String get csvImpGoHistory => 'हिस्ट्री पर जाएं';

  @override
  String get csvImpChooseAnother => 'दूसरी फ़ाइल चुनें';

  @override
  String get csvImpFailedOverline => 'विफल';

  @override
  String get csvImpGuessedOverline => 'इंपोर्ट हुआ, प्रकार अंदाज़े से';

  @override
  String csvImpRowN(String n) {
    return 'पंक्ति $n';
  }

  @override
  String csvImpAndMore(String n) {
    return 'और $n';
  }

  @override
  String get csvImpNotCsv => 'यह CSV फ़ाइल नहीं है';

  @override
  String csvImpNotCsvBody(String file) {
    return '\"$file\" CSV फ़ाइल नहीं है। अपना डेटा CSV (कॉमा से अलग) में एक्सपोर्ट करें और वह फ़ाइल चुनें।';
  }

  @override
  String get csvImpEmptyTitle => 'इस फ़ाइल में कोई पंक्ति नहीं है';

  @override
  String csvImpEmptyBody(String file) {
    return '\"$file\" में कॉलम के नाम हैं पर उनके नीचे कोई लेन-देन नहीं।';
  }

  @override
  String get csvImpMissingTitle => 'एक ज़रूरी कॉलम नहीं है';

  @override
  String csvImpMissingBody(String file, String column) {
    return '\"$file\" में $column कॉलम नहीं है। Kuber को date, amount और type चाहिए; बाकी वैकल्पिक हैं।';
  }

  @override
  String get csvImpFound => 'मिला';

  @override
  String get csvImpMissing => 'नहीं है';

  @override
  String get scVoiceAddTitle => 'वॉइस से जोड़ें';

  @override
  String get scVoiceAddSub => 'बोलिए, बाकी Kuber भर देगा';

  @override
  String get scNew => 'नया';

  @override
  String get scAlwaysHere => 'हमेशा यहाँ';

  @override
  String get scAlwaysHereSub => 'हमेशा यहाँ, हटाया नहीं जा सकता';

  @override
  String scYourActions(String n) {
    return 'आपके विकल्प · 8 में से $n';
  }

  @override
  String get scAddMenuHint =>
      'इस मेन्यू को खोलने के लिए + को देर तक दबाएँ। क्रम बदलने के लिए खींचें।';

  @override
  String csvImpRange(String from, String to) {
    return '$from से $to';
  }

  @override
  String get wdgNameAsk => 'कुबेर से पूछें बार';

  @override
  String get wdgNameVoice => 'आवाज़ से जोड़ें';

  @override
  String get wdgNameQadd => 'त्वरित जोड़ें';

  @override
  String get wdgNameToday => 'आज का खर्च';

  @override
  String get wdgNameLedger => 'उधार दिया और लिया';

  @override
  String get wdgNameCal => 'खर्च कैलेंडर';

  @override
  String get wdgAskHint => 'कुबेर से अपने पैसों के बारे में पूछें';

  @override
  String get wdgTodayTitle => 'आज खर्च किया';

  @override
  String get wdgTodayNothing => 'आज अभी कुछ नहीं';

  @override
  String wdgTodayWeek(String amount) {
    return 'सप्ताह $amount';
  }

  @override
  String wdgTodayLeft(String amount) {
    return 'इस सप्ताह $amount बाकी';
  }

  @override
  String get wdgLedgerGet => 'आपको वापस मिलेगा';

  @override
  String get wdgLedgerOwe => 'आपको देना है';

  @override
  String wdgLedgerNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get wdgLedgerEmpty => 'उधार दिया या लिया पैसा यहाँ ट्रैक करें';

  @override
  String get wdgCalLess => 'कम';

  @override
  String get wdgCalMore => 'ज़्यादा';

  @override
  String get wdgCalEmpty => 'खर्च करते ही दिन भरते जाएँगे';

  @override
  String get wdgDescAsk =>
      'सर्च बार जैसा दिखता है; कीबोर्ड के साथ कुबेर से पूछें खोलता है';

  @override
  String get wdgDescVoice => 'सीधे आवाज़ से जोड़ना शुरू करता है';

  @override
  String get wdgDescQadd => 'लेनदेन जोड़ें खोलता है';

  @override
  String get wdgDescToday => 'आज और इस सप्ताह का खर्च, और बचा बजट';

  @override
  String get wdgDescLedger =>
      'आपको क्या वापस मिलेगा, क्या देना है, और अगली तारीख';

  @override
  String get wdgDescCal => 'इस महीने के दिन, खर्च के हिसाब से रंगे';

  @override
  String get wdgGalTitle => 'होम स्क्रीन विजेट';

  @override
  String wdgGalSub(String n) {
    return '$n विजेट, सब मुफ़्त। आकार बदलने या सेटिंग बदलने के लिए होम स्क्रीन पर विजेट को देर तक दबाएँ।';
  }

  @override
  String get wdgGalAll => 'सभी';

  @override
  String get wdgGalGlance => 'एक नज़र में';

  @override
  String get wdgGalLists => 'सूचियाँ';

  @override
  String get wdgGalCharts => 'चार्ट';

  @override
  String get wdgGalShortcuts => 'शॉर्टकट';

  @override
  String get wdgGalNew => 'नया';

  @override
  String get wdgGalSizes => 'आकार';

  @override
  String get wdgGalAddHome => 'होम स्क्रीन पर जोड़ें';

  @override
  String get wdgGalNote => 'जोड़ते समय सेटिंग: रंग, पृष्ठभूमि और राशि छिपाना।';

  @override
  String get wdgGalFallbackTitle => 'अपनी होम स्क्रीन से जोड़ें';

  @override
  String get wdgGalFallbackBody =>
      'आपका लॉन्चर सीधे विजेट जोड़ने का समर्थन नहीं करता। होम स्क्रीन की खाली जगह को देर तक दबाएँ, विजेट पर टैप करें और सूची में कुबेर ढूँढें।';

  @override
  String get wdgDescNet => 'इस महीने का शुद्ध, आय और खर्च';

  @override
  String get wdgDescAccount => 'एक खाते का शेष';

  @override
  String get wdgDescSms => 'देखने के लिए बैंक संदेश';

  @override
  String get wdgDescEvents => 'अगले 30 दिनों की EMI, SIP, रिमाइंडर आदि';

  @override
  String get wdgDescRecent => 'आपके नवीनतम लेनदेन';

  @override
  String get wdgDescQuick => 'आपके चुने 8 तक बटन';

  @override
  String get wdgDescTrends => '7D, 4W और 6M के साथ खर्च का रुझान';

  @override
  String get wdgDescDonut => 'श्रेणी के अनुसार इस महीने का खर्च';

  @override
  String get wdgDescBudget => 'शीर्ष बजट और सीमा से दूरी';

  @override
  String get wdgDescNotes => 'हाल के नोट्स और नोट जोड़ें';

  @override
  String get proCardExplore => 'Pro फीचर देखें';

  @override
  String get shakeTitle => 'हिलाकर जोड़ें';

  @override
  String get shakeSub => 'लेनदेन जोड़ने के लिए फ़ोन को हिलाएँ';

  @override
  String get shakeKw => 'हिलाना शेक लेनदेन जोड़ें मोशन सेंसर';

  @override
  String get shakePermTitle => 'मोशन सेंसर';

  @override
  String get shakePermDesc =>
      'किसी अनुमति की ज़रूरत नहीं। केवल तब उपयोग होता है जब कुबेर खुला हो और हिलाकर जोड़ें चालू हो। कुछ भी रिकॉर्ड या सेव नहीं होता।';

  @override
  String get shakeOn => 'चालू';

  @override
  String get shakeOff => 'बंद';

  @override
  String get addSetFieldsLabel => 'Kuber ये फ़ील्ड भरता है';

  @override
  String get v711ShakeIntensity => 'कंपन की तीव्रता';

  @override
  String get v711ShakeIntensityOff => 'बंद';

  @override
  String get v711ShakeIntensityLight => 'हल्का';

  @override
  String get v711ShakeIntensityMedium => 'मध्यम';

  @override
  String get v711ShakeIntensityStrong => 'तेज़';

  @override
  String v711HomeMore(int count) {
    return '+ $count और →';
  }

  @override
  String get v711WelcomeBack => 'वापस';

  @override
  String get v711WelcomeDashLine => 'चार्ट और टाइल, आपके अपने तरीके से।';

  @override
  String get v711ProTakeMeThere => 'मुझे वहां ले चलें';

  @override
  String get v711ProAnalyticsName => 'एडवांस्ड एनालिटिक्स';

  @override
  String get v711ProAnalyticsDesc =>
      'सामान्य चार्ट से आगे बढ़ें। देखें कि आपका पैसा समय के साथ कैसे चलता है और कहां जा रहा है।';

  @override
  String get v711ProAnalyticsP1 => 'हफ्तों, महीनों और सालों के ट्रेंड';

  @override
  String get v711ProAnalyticsP2 => 'कैश फ्लो और अनुमान के व्यू';

  @override
  String get v711ProAnalyticsP3 => 'बचत दर और फाइनेंशियल हेल्थ स्कोर';

  @override
  String get v711ProAnalyticsP4 => 'असामान्य खर्च अपने आप पकड़े जाते हैं';

  @override
  String get v711ProDashboardName => 'कस्टम डैशबोर्ड';

  @override
  String get v711ProDashboardDesc =>
      'अपने पैसे के अपने व्यू बनाएं। फिल्टर और चार्ट एक बार चुनें, फिर सेव करें और कभी भी खोलें।';

  @override
  String get v711ProDashboardP1 => 'अकाउंट, कैटेगरी, टैग या रकम से फिल्टर करें';

  @override
  String get v711ProDashboardP2 => 'जो चार्ट देखना चाहें वही चुनें';

  @override
  String get v711ProDashboardP3 => 'डैशबोर्ड सेव करें और बाद में फिर खोलें';

  @override
  String get v711ProDashboardP4 => 'सब कुछ आपके फोन में ही रहता है';

  @override
  String get v711ProSmsName => 'SMS इंपोर्ट';

  @override
  String get v711ProSmsDesc =>
      'बैंक मैसेज को ट्रांजैक्शन में बदलें। Kuber आपके फोन पर SMS पढ़ता है और कुछ भी बाहर नहीं जाता।';

  @override
  String get v711ProSmsP1 => 'बैंक और कार्ड के मैसेज अपने आप ढूंढता है';

  @override
  String get v711ProSmsP2 => 'सेव होने से पहले हर एक को देखें';

  @override
  String get v711ProSmsP3 => 'कभी भी एक SMS पेस्ट करें, हमेशा मुफ्त';

  @override
  String get v711ProSmsP4 => 'मुफ्त: हफ्ते में 5 इंपोर्ट। Pro: असीमित';

  @override
  String get v711ProRemindersName => 'रिमाइंडर';

  @override
  String get v711ProRemindersDesc =>
      'कोई बिल, EMI या भुगतान न चूकें। आपके चुने समय पर Kuber याद दिलाता है।';

  @override
  String get v711ProRemindersP1 => 'तारीख और समय चुनें';

  @override
  String get v711ProRemindersP2 => 'रोज, हर हफ्ते, हर महीने या हर साल दोहराएं';

  @override
  String get v711ProRemindersP3 =>
      'अलर्ट आपके फोन से आते हैं, अकाउंट नहीं चाहिए';

  @override
  String get v711ProRemindersP4 => 'कभी भी बदलें या बंद करें';

  @override
  String get v711ProBackupsName => 'ऑटोमैटिक बैकअप';

  @override
  String get v711ProBackupsDesc =>
      'Kuber को खुद बैकअप सेव करने दें, ताकि आपका डेटा बिना याद रखे सुरक्षित रहे।';

  @override
  String get v711ProBackupsP1 => 'रोज, हर हफ्ते या हर महीने';

  @override
  String get v711ProBackupsP2 => 'आपके चुने फोल्डर में सेव होता है';

  @override
  String get v711ProBackupsP3 => 'कितनी हाल की कॉपी रखनी हैं, चुनें';

  @override
  String get v711ProBackupsP4 => 'मैन्युअल बैकअप सबके लिए मुफ्त रहते हैं';

  @override
  String get v711ProThemesName => 'कस्टम थीम';

  @override
  String get v711ProThemesDesc =>
      'Kuber को अपने जैसा बनाएं। 17 थीम में से चुनें, हर एक लाइट, डार्क या प्योर ब्लैक में।';

  @override
  String get v711ProThemesP1 => 'चुनने के लिए 17 थीम';

  @override
  String get v711ProThemesP2 => 'हर एक के लिए लाइट, डार्क और प्योर ब्लैक';

  @override
  String get v711ProThemesP3 => 'लागू करने से पहले थीम का प्रीव्यू देखें';

  @override
  String get v711ProThemesP4 => 'Kuber Signature मुफ्त रहती है';

  @override
  String get v711ProNotesName => 'Kuber नोट्स';

  @override
  String get v711ProNotesDesc => 'खर्च लिखें और एक ही जगह जल्दी हिसाब करें।';

  @override
  String get v711ProNotesP1 => 'जोड़ लिखें और जवाब देखें';

  @override
  String get v711ProNotesP2 => 'लिस्ट और सरल फॉर्मेटिंग';

  @override
  String get v711ProNotesP3 => 'नोट्स पिन, सर्च और फिल्टर करें';

  @override
  String get v711ProNotesP4 => 'मुफ्त: 2 नोट्स। Pro: असीमित';

  @override
  String get v711ProAskName => 'Kuber से पूछें';

  @override
  String get v711ProAskDesc =>
      'अपने पैसे के बारे में सरल शब्दों में पूछें और अपने ही डेटा से जवाब पाएं।';

  @override
  String get v711ProAskP1 => 'पूछें कि खाने पर कितना खर्च हुआ';

  @override
  String get v711ProAskP2 => 'चैट करके ट्रांजैक्शन जोड़ें';

  @override
  String get v711ProAskP3 => 'जवाब आपके फोन के डेटा से आते हैं';

  @override
  String get v711ProAskP4 => 'मुफ्त: हफ्ते में 5 सवाल। Pro: असीमित';

  @override
  String get v711ProCardsName => 'Kuber कार्ड्स';

  @override
  String get v711ProCardsDesc =>
      'अपने कार्ड एन्क्रिप्टेड वॉल्ट में रखें, अपने PIN के पीछे लॉक।';

  @override
  String get v711ProCardsP1 => 'एन्क्रिप्टेड और सिर्फ आपके फोन में सेव';

  @override
  String get v711ProCardsP2 => 'आपके अपने PIN से लॉक';

  @override
  String get v711ProCardsP3 => 'हर कार्ड एक ही जगह';

  @override
  String get v711ProCardsP4 => 'मुफ्त: 2 कार्ड। Pro: असीमित';

  @override
  String get v711ProCoreName => 'मुख्य सुविधाएं';

  @override
  String get v711ProCoreDesc =>
      'जो चीजें आप रोज इस्तेमाल करते हैं वे सबके लिए मुफ्त हैं, और रहेंगी।';

  @override
  String get v711ProCoreP1 => 'ट्रांजैक्शन, अकाउंट और बजट';

  @override
  String get v711ProCoreP2 => 'हिस्ट्री, कैटेगरी और टैग';

  @override
  String get v711ProCoreP3 => 'बेसिक एनालिटिक्स, एक्सपोर्ट और मैन्युअल बैकअप';

  @override
  String get v711ProCoreP4 => 'होम स्क्रीन विजेट और ऐप लॉक';

  @override
  String get v711SearchBack => 'वापस';

  @override
  String get v711SearchSavedCalcs => 'सहेजी गई गणनाएँ';

  @override
  String get v711SearchBills => 'बिल बंटवारे';

  @override
  String get v711SearchNoteText => 'नोट का टेक्स्ट';

  @override
  String get v711HistoryCancelSearch => 'खोज रद्द करें';
}
