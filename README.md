# u#-dev – portfolio

Strona portfolio Łukasza Górkiewicza we Flutter web, w stylu terminala (PL/EN).

## Uruchomienie

```bash
flutter pub get
flutter run -d chrome
flutter test
```

## Gdzie co jest

- `lib/data/portfolio_data.dart` – kontakt, stack, projekty, lata doświadczenia
- `lib/l10n/app_en.arb`, `app_pl.arb` – teksty (po zmianie: `flutter gen-l10n`)
- `lib/utils/app_theme.dart` – kolory, fonty, motyw
- `lib/widgets/` – sekcje strony
- `web/index.html` – splash wyświetlany do pierwszej klatki Fluttera
- `assets/fonts/` – Inter i JetBrains Mono (OFL), przycięte do Latin + polskich znaków

## Wdrożenie

```bash
flutter build web --release
./build.sh 2.0.0   # buduje obraz nginx (gzip, nginx.conf) i wypycha do docker.ukasz.eu
```

Plan prac: [BACKLOG.md](BACKLOG.md).
