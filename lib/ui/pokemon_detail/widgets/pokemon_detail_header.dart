import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/core/widgets/core_widgets.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';

class PokemonDetailHeader extends StatelessWidget {
  const PokemonDetailHeader({
    required this.pokemon,
    super.key,
  });

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    final primaryType = pokemon.types.isNotEmpty
        ? pokemon.types.first
        : 'normal';
    final typeColor =
        AppColors.typeColors[primaryType] ?? AppColors.typeColors['normal']!;

    return SizedBox(
      height: 300,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: typeColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.elliptical(
                    MediaQuery.of(context).size.width,
                    290,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 18,
            left: 16,
            child: _CircleIconButton(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: () => Navigator.of(context).pop(),
            ),
          ),
          const Positioned(
            top: 18,
            right: 16,
            child: _CircleIconButton(
              icon: Icons.favorite_border_rounded,
            ),
          ),
          PokemonTypeIcon(primaryType: primaryType, width: 210, height: 210),
          Positioned(
            bottom: -50,
            left: 0,
            right: 0,
            child: Hero(
              tag: 'pokemon-image-${pokemon.id}',
              child: Image.network(
                _pokemonImageUrl(pokemon.id),
                width: 200,
                height: 200,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => Icon(
                  Icons.pets,
                  size: 82,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.2),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            icon,
            color: Colors.white,
            size: 18,
          ),
        ),
      ),
    );
  }
}

String _pokemonImageUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';
