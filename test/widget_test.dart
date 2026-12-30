// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:arithmetic_bloc/app.dart';
import 'package:arithmetic_bloc/pages/arithmetic_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the arithmetic calculator', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Arithmetic Bloc'), findsOneWidget);
    expect(find.byType(ArithmeticPage), findsOneWidget);
    expect(find.text('First number'), findsOneWidget);
    expect(find.text('Second number'), findsOneWidget);
  });

  testWidgets('calculates the sum of two numbers', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    await tester.enterText(find.byType(TextField).at(0), '4');
    await tester.enterText(find.byType(TextField).at(1), '6');
    await tester.tap(find.text('Add'));
    await tester.pump();

    expect(find.text('10.0'), findsOneWidget);
  });
}
