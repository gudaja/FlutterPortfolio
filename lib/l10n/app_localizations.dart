import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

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
    Locale('en'),
    Locale('pl'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'u#-dev · Łukasz Górkiewicz'**
  String get appTitle;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'I build software from firmware to frontend'**
  String get heroTitle;

  /// No description provided for @heroDescription.
  ///
  /// In en, this message translates to:
  /// **'Łukasz Górkiewicz — software engineer from Kraków. Flutter apps, Go services, live video over RTSP and WebRTC, C++ and embedded Linux on real hardware.'**
  String get heroDescription;

  /// No description provided for @remoteOpen.
  ///
  /// In en, this message translates to:
  /// **'open'**
  String get remoteOpen;

  /// No description provided for @uptimeYears.
  ///
  /// In en, this message translates to:
  /// **'{years} years shipping code'**
  String uptimeYears(int years);

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'I like the whole stack, down to the metal: a Flutter UI on a touchscreen, a Go service behind it, and C++ firmware talking to the sensors. I care about fast startup, small binaries and code that the next person can read.'**
  String get aboutText;

  /// No description provided for @stackColumnName.
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get stackColumnName;

  /// No description provided for @stackColumnSince.
  ///
  /// In en, this message translates to:
  /// **'since'**
  String get stackColumnSince;

  /// No description provided for @stackColumnWhat.
  ///
  /// In en, this message translates to:
  /// **'what I do with it'**
  String get stackColumnWhat;

  /// No description provided for @stackFlutter.
  ///
  /// In en, this message translates to:
  /// **'Cross-platform apps: iOS, Android, web, desktop and embedded Linux screens'**
  String get stackFlutter;

  /// No description provided for @stackCpp.
  ///
  /// In en, this message translates to:
  /// **'Performance-critical and system code, embedded targets'**
  String get stackCpp;

  /// No description provided for @stackGo.
  ///
  /// In en, this message translates to:
  /// **'Microservices, backend APIs, concurrent pipelines'**
  String get stackGo;

  /// No description provided for @stackVideo.
  ///
  /// In en, this message translates to:
  /// **'Live video: RTSP cameras, WebRTC (STUN/TURN, signaling), go2rtc'**
  String get stackVideo;

  /// No description provided for @stackLinux.
  ///
  /// In en, this message translates to:
  /// **'System administration, shell tooling, servers, Docker'**
  String get stackLinux;

  /// No description provided for @stackEmbedded.
  ///
  /// In en, this message translates to:
  /// **'Microcontrollers, IoT devices, real-time systems, firmware'**
  String get stackEmbedded;

  /// No description provided for @projectVideo.
  ///
  /// In en, this message translates to:
  /// **'Real-time video in a Flutter app for Android and Linux: WebRTC with STOMP/WebSocket signaling, STUN/TURN and a cloud relay, plus RTSP camera streams.'**
  String get projectVideo;

  /// No description provided for @projectGo2rtcMultiSource.
  ///
  /// In en, this message translates to:
  /// **'Pull request to go2rtc, a popular camera streaming server: create a stream from several RTSP sources in a single API call, no config file needed.'**
  String get projectGo2rtcMultiSource;

  /// No description provided for @projectGo2rtcSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Fixed /api/frame.jpeg snapshots for RTSP cameras added on the fly with ?src=, which failed for cameras that need fragment-implied config.'**
  String get projectGo2rtcSnapshot;

  /// No description provided for @projectEasySidemenu.
  ///
  /// In en, this message translates to:
  /// **'Fix in the easy_sidemenu Flutter package: menu items were not removed correctly from the widget tree.'**
  String get projectEasySidemenu;

  /// No description provided for @privateWork.
  ///
  /// In en, this message translates to:
  /// **'commercial'**
  String get privateWork;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s build something'**
  String get contactTitle;

  /// No description provided for @copyEmail.
  ///
  /// In en, this message translates to:
  /// **'Copy email'**
  String get copyEmail;

  /// No description provided for @emailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get emailCopied;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
