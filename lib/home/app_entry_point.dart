import 'package:flutter/material.dart';
import 'package:ehr_app/home/first_screen.dart';
import 'package:ehr_app/home/onboarding/onboarding_page.dart';

/// يقرر هل يعرض شاشات التعريف (أول مرة بس) ولا يروح FirstScreen مباشرة.
class AppEntryPoint extends StatelessWidget {
  const AppEntryPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: OnboardingPage.hasSeenOnboarding(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final seenOnboarding = snapshot.data!;
        return seenOnboarding ? const FirstScreen() : const OnboardingPage();
      },
    );
  }
}
