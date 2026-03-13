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
  String get homeTabPokedex => 'Pokedex';

  @override
  String get homeTabRegions => 'Regions';

  @override
  String get homeTabFavorites => 'Favorites';

  @override
  String get homeTabProfile => 'Profile';
}
