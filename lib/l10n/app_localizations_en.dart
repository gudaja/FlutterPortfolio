// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'u#-dev · Łukasz Górkiewicz';

  @override
  String get heroTitle => 'I build software from firmware to frontend';

  @override
  String get heroDescription =>
      'Łukasz Górkiewicz — software engineer from Kraków. Flutter apps, Go services, live video over RTSP and WebRTC, C++ and embedded Linux on real hardware.';

  @override
  String get remoteOpen => 'open';

  @override
  String uptimeYears(int years) {
    return '$years years shipping code';
  }

  @override
  String get aboutText =>
      'I like the whole stack, down to the metal: a Flutter UI on a touchscreen, a Go service behind it, and C++ firmware talking to the sensors. I care about fast startup, small binaries and code that the next person can read.';

  @override
  String get stackColumnName => 'name';

  @override
  String get stackColumnSince => 'since';

  @override
  String get stackColumnWhat => 'what I do with it';

  @override
  String get stackFlutter =>
      'Cross-platform apps: iOS, Android, web, desktop and embedded Linux screens';

  @override
  String get stackCpp =>
      'Performance-critical and system code, embedded targets';

  @override
  String get stackGo => 'Microservices, backend APIs, concurrent pipelines';

  @override
  String get stackVideo =>
      'Live video: RTSP cameras, WebRTC (STUN/TURN, signaling), go2rtc';

  @override
  String get stackLinux =>
      'System administration, shell tooling, servers, Docker';

  @override
  String get stackEmbedded =>
      'Microcontrollers, IoT devices, real-time systems, firmware';

  @override
  String get projectVideo =>
      'Real-time video in a Flutter app for Android and Linux: WebRTC with STOMP/WebSocket signaling, STUN/TURN and a cloud relay, plus RTSP camera streams.';

  @override
  String get projectGo2rtcMultiSource =>
      'Pull request to go2rtc, a popular camera streaming server: create a stream from several RTSP sources in a single API call, no config file needed.';

  @override
  String get projectGo2rtcSnapshot =>
      'Fixed /api/frame.jpeg snapshots for RTSP cameras added on the fly with ?src=, which failed for cameras that need fragment-implied config.';

  @override
  String get projectEasySidemenu =>
      'Fix in the easy_sidemenu Flutter package: menu items were not removed correctly from the widget tree.';

  @override
  String get privateWork => 'commercial';

  @override
  String get contactTitle => 'Let\'s build something';

  @override
  String get copyEmail => 'Copy email';

  @override
  String get emailCopied => 'Email copied to clipboard';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get menu => 'Menu';
}
