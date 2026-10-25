# Backlog – odświeżenie portfolio

Stan na 2026-10-25 (Flutter 3.47.4). Wybrany kierunek: **A · Terminal**.

## 1. Odświeżenie wyglądu strony
- [x] Wybrać kierunek wizualny z 4 koncepcji (Terminal / Bento / Editorial / Aurora) → A · Terminal
- [x] Nowy system kolorów i typografii: tokeny w `lib/utils/app_theme.dart`
- [x] Przebudować Hero zgodnie z wybraną koncepcją (`$ whoami` + okno terminala ze `status.yaml`)
- [x] Zastąpić paski procentowe umiejętności tabelą `ls -l ~/stack`
- [x] Dodać sekcję projektów (`git log --projects`, dane w `lib/data/portfolio_data.dart`)
- [x] Ikony: stare PNG usunięte, nowy layout ich nie potrzebuje
- [x] Zaktualizować teksty (PL/EN, copyright z bieżącym rokiem, opis pod embedded/Linux/Go)
- [x] Usunąć zbędne debug `print`
- [ ] Uzupełnić `yearsOfExperience` w `portfolio_data.dart` (pokaże `$ uptime` w terminalu)
- [ ] Opcjonalnie: rok startu przy każdej technologii (`since`) – pokaże kolumnę „since” w tabeli
- [x] Projekty zastąpione PR-ami do go2rtc i easy_sidemenu + karta wideo WebRTC/RTSP; dodane `video/` w stacku
- [ ] Więcej PR-ów / zdjęcia urządzeń

## 2. Aktualizacja bibliotek
- [x] `google_fonts` usunięty – Inter i JetBrains Mono wbudowane jako assety (przycięte do Latin + PL)
- [x] `flutter_lints` 1.0.4 → 6.0.0, `flutter analyze` czysty
- [x] Usunięte nieużywane: `flutter_staggered_grid_view`, `flutter_svg`, `animated_text_kit`, `cupertino_icons`
- [x] Usunięte `get` i `universal_html` (język z `PlatformDispatcher`)
- [x] Pozostałe zaktualizowane do najnowszych: `intl`, `provider`, `shared_preferences`, `url_launcher`
- [x] `withOpacity` → `withValues(alpha:)`
- [x] `flutter build web` działa
- [x] Testy widgetów (`test/portfolio_test.dart`)

## 3. Start aplikacji bez białej strony
- [x] `web/index.html` na nowym bootstrapie (`flutter_bootstrap.js`), bez starego service workera
- [x] Splash w czystym HTML/CSS (tło `#0B0E11`, logo, pasek ładowania), znika po `flutter-first-frame`
- [x] `background_color` / `theme_color` w `web/manifest.json` + poprawione ścieżki ikon
- [x] Fonty jako assety (brak mignięcia fontu), preload `main.dart.js` i fontu splasha
- [x] Język wczytywany przed `runApp` (brak przeskoku EN→PL po starcie)
- [x] nginx: gzip + rewalidacja cache (`nginx.conf`), `.dockerignore` (bez `*.symbols`)
- [ ] Rozważyć build `--wasm` (dry run przechodzi)
- [ ] Zbudować i wypchnąć obraz: `./build.sh <wersja>`
