import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';
import 'package:portfolio/providers/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpPortfolio(WidgetTester tester, {required Size size}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({'language': 'en'});
  final language = await LanguageProvider.load();
  await tester.pumpWidget(
    ChangeNotifierProvider.value(value: language, child: const PortfolioApp()),
  );
  await tester.pump(const Duration(seconds: 3));
}

void main() {
  testWidgets('renders every section on desktop', (tester) async {
    await pumpPortfolio(tester, size: const Size(1400, 900));

    expect(find.text('./about'), findsOneWidget);
    expect(find.text('\$ ls -l ~/stack', skipOffstage: false), findsOneWidget);
    expect(find.text('RTSP snapshot fix', skipOffstage: false), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('language toggle switches to Polish', (tester) async {
    await pumpPortfolio(tester, size: const Size(1400, 900));

    await tester.tap(find.byTooltip('Change language'));
    await tester.pump(const Duration(seconds: 1));

    expect(
      find.textContaining('Tworzę oprogramowanie', findRichText: true),
      findsOneWidget,
    );
  });

  testWidgets('lays out on a phone without overflow', (tester) async {
    await pumpPortfolio(tester, size: const Size(360, 780));

    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    await tester.drag(
      find.byType(SingleChildScrollView),
      const Offset(0, -3000),
    );
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
  });
}
