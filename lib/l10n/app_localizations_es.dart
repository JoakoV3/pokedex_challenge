// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Pokédex';

  @override
  String get onboardingSlide1Title => 'Todos los Pokémon en un solo lugar';

  @override
  String get onboardingSlide1Description =>
      'Accede a una amplia lista de Pokémon de todas las generaciones creadas por Nintendo';

  @override
  String get onboardingSlide2Title => 'Mantén tu Pokédex actualizada';

  @override
  String get onboardingSlide2Description =>
      'Regístrate y guarda tu perfil, Pokémon favoritos, configuraciones y mucho más en la aplicación';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingAccept => 'Empecemos';

  @override
  String get homeSearchPlaceholder => 'Procurar Pókemon...';

  @override
  String get homeTabPokedex => 'Pokedex';

  @override
  String get homeTabRegions => 'Regiones';

  @override
  String get homeTabFavorites => 'Favoritos';

  @override
  String get homeTabProfile => 'Perfil';
}
