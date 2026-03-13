import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';

/// Badge que muestra el tipo del Pokémon con ícono en círculo blanco.
class PokemonTypeBadge extends StatelessWidget {
  const PokemonTypeBadge({
    required this.type,
    super.key,
  });

  final String type;

  Color _getTypeColor() {
    return AppColors.typeColors[type] ?? AppColors.typeColors['normal']!;
  }

  String _getTypeName(AppLocalizations l10n) {
    switch (type) {
      case 'grass':
        return l10n.typeGrass;
      case 'fire':
        return l10n.typeFire;
      case 'water':
        return l10n.typeWater;
      case 'poison':
        return l10n.typePoison;
      case 'electric':
        return l10n.typeElectric;
      case 'flying':
        return l10n.typeFlying;
      case 'bug':
        return l10n.typeBug;
      case 'psychic':
        return l10n.typePsychic;
      case 'fighting':
        return l10n.typeFighting;
      case 'rock':
        return l10n.typeRock;
      case 'ground':
        return l10n.typeGround;
      case 'ice':
        return l10n.typeIce;
      case 'dragon':
        return l10n.typeDragon;
      case 'fairy':
        return l10n.typeFairy;
      case 'dark':
        return l10n.typeDark;
      case 'steel':
        return l10n.typeSteel;
      case 'ghost':
        return l10n.typeGhost;
      case 'normal':
      default:
        return l10n.typeNormal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final typeColor = _getTypeColor();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: typeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _TypeIconCircle(
            type: type,
            color: typeColor,
          ),
          const SizedBox(width: 6),
          Text(
            _getTypeName(l10n),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeIconCircle extends StatelessWidget {
  const _TypeIconCircle({
    required this.type,
    required this.color,
  });

  final String type;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(3),
      child: Center(
        child: SvgPicture.asset(
          'assets/type_icons/$type.svg',
          width: 14,
          height: 14,
          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        ),
      ),
    );
  }
}
