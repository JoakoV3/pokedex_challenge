// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pokédex';

  @override
  String get onboardingSlide1Title => 'All Pokémon in one place';

  @override
  String get onboardingSlide1Description =>
      'Access a wide list of Pokémon from all generations created by Nintendo';

  @override
  String get onboardingSlide2Title => 'Keep your Pokédex updated';

  @override
  String get onboardingSlide2Description =>
      'Register and save your profile, favorite Pokémon, settings and more in the app';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingAccept => 'Let\'s start';

  @override
  String get homeSearchPlaceholder => 'Search Pokémon...';

  @override
  String get homeFilterButton => 'Filters';

  @override
  String get homeClearFilter => 'Clear filter';

  @override
  String get homeFilterTitle => 'Filter by your preferences';

  @override
  String get homeFilterTypeSection => 'Type';

  @override
  String get homeFilterApply => 'Apply';

  @override
  String get homeFilterCancel => 'Cancel';

  @override
  String homeResultsFound(int count) {
    return '$count results found';
  }

  @override
  String get typeGrass => 'Grass';

  @override
  String get typeFire => 'Fire';

  @override
  String get typeWater => 'Water';

  @override
  String get typePoison => 'Poison';

  @override
  String get typeElectric => 'Electric';

  @override
  String get typeFlying => 'Flying';

  @override
  String get typeBug => 'Bug';

  @override
  String get typePsychic => 'Psychic';

  @override
  String get typeFighting => 'Fighting';

  @override
  String get typeRock => 'Rock';

  @override
  String get typeGround => 'Ground';

  @override
  String get typeIce => 'Ice';

  @override
  String get typeDragon => 'Dragon';

  @override
  String get typeFairy => 'Fairy';

  @override
  String get typeDark => 'Dark';

  @override
  String get typeSteel => 'Steel';

  @override
  String get typeGhost => 'Ghost';

  @override
  String get typeNormal => 'Normal';

  @override
  String get homeTabPokedex => 'Pokedex';

  @override
  String get homeTabRegions => 'Regions';

  @override
  String get homeTabFavorites => 'Favorites';

  @override
  String get homeTabProfile => 'Profile';

  @override
  String pokemonDetailNumber(Object number) {
    return 'N°$number';
  }

  @override
  String get pokemonDetailWeightLabel => 'Weight';

  @override
  String get pokemonDetailHeightLabel => 'Height';

  @override
  String get pokemonDetailBaseExperienceLabel => 'Base experience';

  @override
  String get pokemonDetailAbilitiesLabel => 'Abilities';

  @override
  String get pokemonDetailNoData => 'No data';

  @override
  String pokemonDetailWeightValue(Object value) {
    return '$value kg';
  }

  @override
  String pokemonDetailHeightValue(Object value) {
    return '$value m';
  }

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmptyTitle => 'No Pokémon marked as favorite';

  @override
  String get favoritesEmptySubtitle =>
      'Click on the heart icon of your favorite Pokémon and they will appear here.';

  @override
  String get comingSoonTitle => 'Very soon available!';

  @override
  String get comingSoonSubtitle =>
      'We are working to bring you this section. Come back later to discover all the news.';
}
