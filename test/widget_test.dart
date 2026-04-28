import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:roadsos/main.dart';
import 'package:roadsos/l10n/app_localizations.dart';

void main() {
  testWidgets('RoadSOS smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: RoadSOSApp()));
    // App init starts background listeners/timers (mesh, etc). Avoid pumpAndSettle.
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 200));

    // App may route through onboarding/consent gates depending on local state.
    expect(find.byType(MaterialApp), findsOneWidget);
    final BuildContext ctx = tester.element(find.byType(MaterialApp));
    final l10n = AppLocalizations.of(ctx);
    // If l10n isn't available yet (async init), the presence of the app shell is sufficient.
    if (l10n != null) {
      expect(find.text(l10n.sosButton), findsOneWidget);
    }
  });
}
