import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';

/// URL base para las imágenes oficiales de Pokémon
String _pokemonImageUrl(int id) =>
    'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png';

/// Card que muestra un Pokémon con su número, nombre, tipos e imagen.
class PokemonCard extends StatelessWidget {
  const PokemonCard({
    super.key,
    required this.pokemon,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final Pokemon pokemon;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  Color _getCardColor() {
    final primaryType = pokemon.types.isNotEmpty ? pokemon.types.first : 'normal';
    return AppColors.typeColors[primaryType] ?? AppColors.typeColors['normal']!;
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'grass':
        return Icons.eco;
      case 'fire':
        return Icons.local_fire_department;
      case 'water':
        return Icons.water_drop;
      case 'poison':
        return Icons.science;
      case 'electric':
        return Icons.bolt;
      case 'flying':
        return Icons.flight;
      case 'bug':
        return Icons.bug_report;
      case 'psychic':
        return Icons.psychology;
      case 'fighting':
        return Icons.sports_mma;
      case 'rock':
        return Icons.landscape;
      case 'ground':
        return Icons.terrain;
      case 'ice':
        return Icons.ac_unit;
      case 'dragon':
        return Icons.pets;
      case 'fairy':
        return Icons.auto_awesome;
      case 'dark':
        return Icons.nightlight_round;
      case 'steel':
        return Icons.build;
      case 'ghost':
        return Icons.visibility_off;
      case 'normal':
      default:
        return Icons.circle;
    }
  }

  String _capitalize(String text) =>
      text.isNotEmpty ? '${text[0].toUpperCase()}${text.substring(1)}' : text;

  @override
  Widget build(BuildContext context) {
    final cardColor = _getCardColor();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Contenido principal
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Lado izquierdo: número, nombre, tipos
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'N°${pokemon.id.toString().padLeft(3, '0')}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _capitalize(pokemon.name),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: pokemon.types
                              .map(
                                (type) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _getTypeIcon(type),
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _capitalize(type),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                  // Imagen del Pokémon
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Círculo de fondo decorativo
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Image.network(
                          _pokemonImageUrl(pokemon.id),
                          width: 88,
                          height: 88,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.pets,
                            size: 48,
                            color: Colors.white.withOpacity(0.8),
                          ),
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Botón de favorito
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: onFavoriteTap,
                child: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
