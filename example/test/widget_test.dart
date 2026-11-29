import 'package:country_selector_example/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the page submits the exact ISO code in English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('en')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const CountrySelectorExampleApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open selector page'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), 'ci');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(find.text('Ivory Coast'), findsOneWidget);
    expect(find.text('CI'), findsOneWidget);
    expect(find.text('Dial code: 225'), findsOneWidget);
  });

  testWidgets('the sheet returns an Arabic result found by dial code', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const CountrySelectorExampleApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open selector sheet'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), '+20');
    await tester.pumpAndSettle();
    await tester.tap(find.text('مصر'));
    await tester.pumpAndSettle();

    expect(find.text('مصر'), findsOneWidget);
    expect(find.text('EG'), findsOneWidget);
    expect(find.text('Dial code: 20'), findsOneWidget);
  });
}
