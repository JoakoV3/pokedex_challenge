import 'package:pokedex_app/l10n/app_localizations.dart';

String capitalize(String text) =>
    text.isNotEmpty ? '${text[0].toUpperCase()}${text.substring(1)}' : text;

String formatPokemonNumber(int id) => id.toString().padLeft(3, '0');

/// Retorna el nombre localizado de un tipo de Pokémon.
String getLocalizedTypeName(AppLocalizations l10n, String type) {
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
      return l10n.typeNormal;
    default:
      return type;
  }
}
