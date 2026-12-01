import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:helloword/main.dart';

void main() {
  testWidgets('Greets the world by default', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Hello, World!'), findsOneWidget);
  });

  testWidgets('Greets the entered name', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Ada');
    await tester.tap(find.text('Greet'));
    await tester.pump();

    expect(find.text('Hello, Ada!'), findsOneWidget);
  });

  testWidgets('Empty name falls back to World', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Ada');
    await tester.tap(find.text('Greet'));
    await tester.pump();
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.text('Greet'));
    await tester.pump();

    expect(find.text('Hello, World!'), findsOneWidget);
  });
}
