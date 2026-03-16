import 'package:flutter/material.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';

/// Botón circular de favorito con borde gris y corazón.
class PokemonCardFavoriteButton extends StatelessWidget {
  const PokemonCardFavoriteButton({
    required this.isFavorite,
    this.onTap,
    super.key,
  });

  final bool isFavorite;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.greyBg,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
