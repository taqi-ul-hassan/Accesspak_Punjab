import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:accesspak_punjab/features/auth/auth_repository.dart';
import 'package:accesspak_punjab/features/auth/auth_screens.dart';
import 'package:accesspak_punjab/features/onboarding/onboarding_flow.dart';

void main() {
  testWidgets('onboarding offers guest directory without an account', (
    tester,
  ) async {
    var entered = false;
    await tester.pumpWidget(
      MaterialApp(
        home: OnboardingFlow(
          auth: UnconfiguredAuthRepository(),
          onGuest: () => entered = true,
          onAuthenticated: () => fail('No account is configured'),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('Continue as guest'));
    expect(entered, isTrue);
  });

  testWidgets('unconfigured account never reports successful sign in', (
    tester,
  ) async {
    var authenticated = false;
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(
          auth: UnconfiguredAuthRepository(),
          onAuthenticated: () => authenticated = true,
        ),
      ),
    );
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'person@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pump();
    expect(authenticated, isFalse);
    expect(
      find.textContaining('Cloud accounts are not configured'),
      findsOneWidget,
    );
  });
}
