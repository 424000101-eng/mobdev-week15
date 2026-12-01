import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';

import 'package:week15_navigation_forms/main.dart';

void main() {
  testWidgets('empty form shows errors and does not navigate',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Registration Submitted'), findsNothing);
  });

  testWidgets('malformed email is rejected', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
        find.byKey(const Key('nameField')), 'Juan Dela Cruz');
    await tester.enterText(find.byKey(const Key('emailField')), 'juan@');
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pump();

    expect(
      find.text(
          'Enter a valid email with @ and a domain (e.g. juan@example.com).'),
      findsOneWidget,
    );
    expect(find.text('Registration Submitted'), findsNothing);
  });

  testWidgets('valid input opens confirmation and Back returns',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(
        find.byKey(const Key('nameField')), 'Juan Dela Cruz');
    await tester.enterText(
        find.byKey(const Key('emailField')), 'juan@example.com');
    await tester.tap(find.byKey(const Key('submitButton')));
    await tester.pumpAndSettle();

    expect(find.text('Registration Submitted'), findsOneWidget);
    expect(find.text('Full Name: Juan Dela Cruz'), findsOneWidget);
    expect(find.text('Email Address: juan@example.com'), findsOneWidget);

    await tester.tap(find.byKey(const Key('backButton')));
    await tester.pumpAndSettle();

    expect(find.text('Registration Form'), findsOneWidget);
  });
}
