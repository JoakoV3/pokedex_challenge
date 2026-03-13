import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';

String _pokemonImageUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';

/// Área de imagen del Pokémon con forma decorativa de fondo según el tipo.
class PokemonCardImage extends StatelessWidget {
  const PokemonCardImage({
    required this.pokemonId,
    required this.primaryType,
    super.key,
  });

  final int pokemonId;
  final String primaryType;

  @override
  Widget build(BuildContext context) {
    final typeColor =
        AppColors.typeColors[primaryType] ?? AppColors.typeColors['normal']!;

    return Container(
      width: 110,
      color: typeColor,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (bounds) => LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.white.withValues(alpha: 0),
                ],
              ).createShader(bounds),
              child: SvgPicture.asset(
                'assets/type_icons/$primaryType.svg',
                width: 94,
              ),
            ),
          ),
          Image.network(
            _pokemonImageUrl(pokemonId),
            width: 90,
            height: 90,
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => Icon(
              Icons.pets,
              size: 48,
              color: Colors.grey.shade400,
            ),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: typeColor,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
