import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/provider/main_tab_provider.dart';

class AppBottomNav extends ConsumerWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selectedIndex = ref.watch(mainSelectedTabProvider);
    final tabNotifier = ref.read(mainSelectedTabProvider.notifier);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: l10n.homeTabPokedex,
                isSelected: selectedIndex == 0,
                onTap: () => tabNotifier.selectIndex(0),
              ),
              _NavItem(
                icon: Icons.public_rounded,
                label: l10n.homeTabRegions,
                isSelected: selectedIndex == 1,
                onTap: () => tabNotifier.selectIndex(1),
              ),
              _NavItem(
                icon: Icons.favorite_rounded,
                label: l10n.homeTabFavorites,
                isSelected: selectedIndex == 2,
                onTap: () => tabNotifier.selectIndex(2),
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: l10n.homeTabProfile,
                isSelected: selectedIndex == 3,
                onTap: () => tabNotifier.selectIndex(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? AppColors.pokemonBlue : Colors.grey,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? AppColors.pokemonBlue : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
