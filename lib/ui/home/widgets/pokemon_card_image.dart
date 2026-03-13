import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';

String _pokemonImageUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

/// Área de imagen del Pokémon con forma decorativa de fondo según el tipo.
class PokemonCardImage extends StatelessWidget {
  const PokemonCardImage({
    required this.pokemonId,
    required this.primaryType,
    super.key,
  });

  final int pokemonId;
  final String primaryType;

  IconData _getTypeShapeIcon() {
    switch (primaryType) {
      case 'grass':
        return Icons.eco;
      case 'fire':
        return Icons.local_fire_department;
      case 'water':
        return Icons.water_drop;
      case 'electric':
        return Icons.bolt;
      case 'psychic':
        return Icons.psychology;
      default:
        return Icons.circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeColor =
        AppColors.typeColors[primaryType] ?? AppColors.typeColors['normal']!;

    return SizedBox(
      width: 110,
      height: 110,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -10,
            top: -10,
            child: Icon(
              _getTypeShapeIcon(),
              size: 100,
              color: typeColor.withValues(alpha: 0.25),
            ),
          ),
          Image.network(
            _pokemonImageUrl(pokemonId),
            width: 96,
            height: 96,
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
