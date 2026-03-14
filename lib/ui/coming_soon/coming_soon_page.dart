import 'package:flutter/material.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';

/// Placeholder page for sections that are not yet implemented.
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({
    super.key,
    this.section,
  });

  /// Optional section identifier for future customization.
  final String? section;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/onboarding/slide_1.png',
              height: 160,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 32),
            Text(
              l10n.comingSoonTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
