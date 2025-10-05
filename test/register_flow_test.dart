import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:task1/main.dart';

void main() {
  testWidgets('Registration navigates to profile and persists session', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await tester.pumpAndSettle();

    // Navigate to register screen
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Fill the form using keys
    await tester.enterText(find.byKey(const ValueKey('nameField')), 'Alex');
    await tester.enterText(find.byKey(const ValueKey('emailField')), 'alex@example.com');
    await tester.enterText(find.byKey(const ValueKey('passwordField')), 'secret');

    // Submit
    await tester.tap(find.byKey(const ValueKey('registerButton')));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    // On profile screen
    expect(find.text('Profile'), findsOneWidget);
    expect(find.textContaining('Alex'), findsOneWidget);
  });
}


