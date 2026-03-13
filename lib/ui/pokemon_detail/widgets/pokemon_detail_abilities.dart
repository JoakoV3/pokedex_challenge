import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/core/utils/formatters.dart';

class PokemonDetailAbilities extends StatelessWidget {
  const PokemonDetailAbilities({
    required this.abilities,
    super.key,
  });

  final List<String> abilities;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: abilities
          .map(
            (ability) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.pokemonBlueLight,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                capitalize(ability.replaceAll('-', ' ')),
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
