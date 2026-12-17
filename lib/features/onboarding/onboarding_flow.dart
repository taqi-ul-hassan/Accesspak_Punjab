import 'package:flutter/material.dart';

import '../auth/auth_repository.dart';
import '../auth/auth_screens.dart';

/// Product introduction and account entry. [onGuest] enters the existing
/// directory without creating or implying an authenticated session.
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({
    super.key,
    required this.auth,
    required this.onGuest,
    required this.onAuthenticated,
    this.onLanguageChanged,
  });

  final AuthRepository auth;
  final VoidCallback onGuest;
  final VoidCallback onAuthenticated;
  final ValueChanged<String>? onLanguageChanged;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int step = 0;
  String language = 'English';
  bool checking = true;

  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    try {
      final email = await widget.auth.currentUserEmail();
      if (!mounted) return;
      if (email != null) {
        widget.onAuthenticated();
        return;
      }
    } catch (_) {
      // Account restoration must never block guest discovery.
    }
    if (mounted) setState(() => checking = false);
  }

  @override
  Widget build(BuildContext context) {
    if (checking) {
      return const Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.accessible_forward, size: 60),
              SizedBox(height: 16),
              Text('AccessPak Punjab'),
              SizedBox(height: 16),
              CircularProgressIndicator(),
            ],
          ),
        ),
      );
    }
    final titles = [
      'Find places for your visit',
      'Explore accessibility details',
      'Help the community map Punjab',
      'Choose your language',
    ];
    final descriptions = [
      'Search venues by city and the facilities you need.',
      'Check each facility and its evidence status before you travel.',
      'Submit observations for review when you visit a place.',
      'You can change language later in Settings.',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('AccessPak Punjab')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    [
                      Icons.explore_outlined,
                      Icons.fact_check_outlined,
                      Icons.people_outline,
                      Icons.language,
                    ][step],
                    size: 72,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    titles[step],
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(descriptions[step], textAlign: TextAlign.center),
                  if (step == 3) ...[
                    const SizedBox(height: 20),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'English', label: Text('English')),
                        ButtonSegment(value: 'Urdu', label: Text('اردو')),
                      ],
                      selected: {language},
                      onSelectionChanged: (value) {
                        setState(() => language = value.first);
                        widget.onLanguageChanged?.call(value.first);
                      },
                    ),
                  ],
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed: step < 3
                        ? () => setState(() => step++)
                        : () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => AuthWelcomeScreen(
                                auth: widget.auth,
                                onGuest: widget.onGuest,
                                onAuthenticated: widget.onAuthenticated,
                              ),
                            ),
                          ),
                    child: Text(step < 3 ? 'Continue' : 'Get started'),
                  ),
                  TextButton(
                    onPressed: widget.onGuest,
                    child: const Text('Continue as guest'),
                  ),
                  if (step > 0)
                    TextButton(
                      onPressed: () => setState(() => step--),
                      child: const Text('Back'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
