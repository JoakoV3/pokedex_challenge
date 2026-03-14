import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/core/utils/formatters.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';

/// Lista de tipos de Pokémon con checkboxes e íconos para filtrar.
class PokemonTypeFilter extends StatelessWidget {
  const PokemonTypeFilter({
    required this.selectedTypes,
    required this.expandedNotifier,
    required this.onSelectionChanged,
    super.key,
  });

  final Set<String> selectedTypes;
  final ValueNotifier<bool> expandedNotifier;
  final ValueChanged<Set<String>> onSelectionChanged;

  static const List<String> allTypes = [
    'water',
    'dragon',
    'electric',
    'fairy',
    'ghost',
    'fire',
    'ice',
    'grass',
    'bug',
    'fighting',
    'normal',
    'dark',
    'steel',
    'rock',
    'psychic',
    'ground',
    'poison',
    'flying',
  ];

  void _toggleType(String type) {
    final next = Set<String>.from(selectedTypes);
    if (next.contains(type)) {
      next.remove(type);
    } else {
      next.add(type);
    }
    onSelectionChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder<bool>(
      valueListenable: expandedNotifier,
      builder: (_, expanded, __) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _TypeSectionHeader(
              l10n: l10n,
              expanded: expanded,
              onTap: () => expandedNotifier.value = !expandedNotifier.value,
            ),
            if (expanded)
              Expanded(
                child: ListView.separated(
                  itemCount: allTypes.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1, color: Colors.grey.shade100),
                  itemBuilder: (context, index) {
                    final type = allTypes[index];
                    return _TypeFilterTile(
                      type: type,
                      isSelected: selectedTypes.contains(type),
                      l10n: l10n,
                      onToggle: () => _toggleType(type),
                    );
                  },
                ),
              )
            else
              const Spacer(),
          ],
        );
      },
    );
  }
}

class _TypeSectionHeader extends StatelessWidget {
  const _TypeSectionHeader({
    required this.l10n,
    required this.expanded,
    required this.onTap,
  });

  final AppLocalizations l10n;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.homeFilterTypeSection,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Icon(
              expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeFilterTile extends StatelessWidget {
  const _TypeFilterTile({
    required this.type,
    required this.isSelected,
    required this.l10n,
    required this.onToggle,
  });

  final String type;
  final bool isSelected;
  final AppLocalizations l10n;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final typeColor =
        AppColors.typeColors[type] ?? AppColors.typeColors['normal']!;

    return CheckboxListTile(
      value: isSelected,
      onChanged: (_) => onToggle(),
      title: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: typeColor,
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(5),
            child: SvgPicture.asset(
              'assets/type_icons/$type.svg',
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            getLocalizedTypeName(l10n, type),
            style: const TextStyle(fontSize: 15),
          ),
        ],
      ),
      activeColor: AppColors.primaryColor,
      controlAffinity: ListTileControlAffinity.trailing,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}
