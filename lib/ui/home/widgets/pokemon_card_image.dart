import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/core/widgets/pokemon_type_icon.dart';

String pokemonImageUrl(int id) =>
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
            child: PokemonTypeIcon(
              width: 94,
              height: 94,
              primaryType: primaryType,
            ),
          ),
          Hero(
            tag: 'pokemon-image-$pokemonId',
            child: Image.network(
              pokemonImageUrl(pokemonId),
              width: 70,
              height: 70,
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
          ),
        ],
      ),
    );
  }
}
