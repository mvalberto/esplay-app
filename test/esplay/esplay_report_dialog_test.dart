import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/esplay/esplay_requests.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/esplay/esplay_report_dialog.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  tearDown(() => PlatformDetection.setTvMode(false));

  testWidgets('con mando, abajo desde el texto llega a los botones', (tester) async {
    PlatformDetection.setTvMode(true);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: Scaffold(
          body: EsplayReportDialog(itemId: '1', title: 'Prueba', api: EsplayRequestsApi()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'no se oye');
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.focusNode!.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(field.focusNode!.hasFocus, isFalse);
    expect(FocusManager.instance.primaryFocus, isNotNull);
  });
}
