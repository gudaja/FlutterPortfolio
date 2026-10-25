// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'u#-dev · Łukasz Górkiewicz';

  @override
  String get heroTitle => 'Tworzę oprogramowanie od firmware po frontend';

  @override
  String get heroDescription =>
      'Łukasz Górkiewicz — programista z Krakowa. Aplikacje we Flutterze, serwisy w Go, wideo na żywo przez RTSP i WebRTC, C++ i embedded Linux na prawdziwym sprzęcie.';

  @override
  String get remoteOpen => 'otwarty';

  @override
  String uptimeYears(int years) {
    return '$years lat dostarczania kodu';
  }

  @override
  String get aboutText =>
      'Lubię cały stos, aż do sprzętu: interfejs we Flutterze na ekranie dotykowym, serwis w Go za nim i firmware w C++ rozmawiający z czujnikami. Zależy mi na szybkim starcie, małych binarkach i kodzie, który następna osoba zrozumie.';

  @override
  String get stackColumnName => 'nazwa';

  @override
  String get stackColumnSince => 'od';

  @override
  String get stackColumnWhat => 'co z tym robię';

  @override
  String get stackFlutter =>
      'Aplikacje wieloplatformowe: iOS, Android, web, desktop i ekrany na embedded Linux';

  @override
  String get stackCpp =>
      'Kod systemowy i krytyczny wydajnościowo, platformy embedded';

  @override
  String get stackGo =>
      'Mikroserwisy, API backendowe, przetwarzanie współbieżne';

  @override
  String get stackVideo =>
      'Wideo na żywo: kamery RTSP, WebRTC (STUN/TURN, sygnalizacja), go2rtc';

  @override
  String get stackLinux =>
      'Administracja systemami, narzędzia w shellu, serwery, Docker';

  @override
  String get stackEmbedded =>
      'Mikrokontrolery, urządzenia IoT, systemy czasu rzeczywistego, firmware';

  @override
  String get projectVideo =>
      'Wideo w czasie rzeczywistym w aplikacji Flutter na Androida i Linuxa: WebRTC z sygnalizacją STOMP/WebSocket, STUN/TURN i relay przez chmurę oraz strumienie z kamer RTSP.';

  @override
  String get projectGo2rtcMultiSource =>
      'Pull request do go2rtc, popularnego serwera streamingu z kamer: tworzenie strumienia z kilku źródeł RTSP jednym wywołaniem API, bez pliku konfiguracyjnego.';

  @override
  String get projectGo2rtcSnapshot =>
      'Naprawa snapshotów /api/frame.jpeg dla kamer RTSP dodawanych w locie przez ?src=, które nie działały dla kamer wymagających konfiguracji z fragmentu URL.';

  @override
  String get projectEasySidemenu =>
      'Poprawka w pakiecie Flutter easy_sidemenu: elementy menu nie były poprawnie usuwane z drzewa widgetów.';

  @override
  String get privateWork => 'komercyjny';

  @override
  String get contactTitle => 'Zbudujmy coś razem';

  @override
  String get copyEmail => 'Kopiuj email';

  @override
  String get emailCopied => 'Email skopiowany do schowka';

  @override
  String get changeLanguage => 'Zmień język';

  @override
  String get menu => 'Menu';
}
