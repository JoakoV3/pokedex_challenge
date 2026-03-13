import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/core/utils/formatters.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_card_favorite_button.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_card_image.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_type_badge.dart';

/// Card que muestra un Pokémon con su número, nombre, tipos e imagen.
class PokemonCard extends StatelessWidget {
  const PokemonCard({
    required this.pokemon,
    super.key,
    this.isFavorite = false,
    this.onFavoriteTap,
    this.onTap,
  });

  final Pokemon pokemon;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onTap;

  Color _getCardColor() {
    final primaryType = pokemon.types.isNotEmpty
        ? pokemon.types.first
        : 'normal';
    final typeColor =
        AppColors.typeColors[primaryType] ?? AppColors.typeColors['normal']!;
    return typeColor.withValues(alpha: 0.50);
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = _getCardColor();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          height: 125,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _PokemonCardInfo(
                        pokemon: pokemon,
                        capitalize: capitalize,
                      ),
                    ),
                    PokemonCardImage(
                      pokemonId: pokemon.id,
                      primaryType: pokemon.types.isNotEmpty
                          ? pokemon.types.first
                          : 'normal',
                    ),
                  ],
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: PokemonCardFavoriteButton(
                    isFavorite: isFavorite,
                    onTap: onFavoriteTap,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PokemonCardInfo extends StatelessWidget {
  const _PokemonCardInfo({
    required this.pokemon,
    required this.capitalize,
  });

  final Pokemon pokemon;
  final String Function(String) capitalize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'N°${formatPokemonNumber(pokemon.id)}',
            style: const TextStyle(
              color: AppColors.textColor,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            capitalize(pokemon.name),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 21,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: pokemon.types
                .map((type) => PokemonTypeBadge(type: type))
                .toList(),
          ),
        ],
      ),
    );
  }
}
