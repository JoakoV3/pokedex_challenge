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
  String get homeSearchPlaceholder => 'Buscar Pókemon...';

  @override
  String get homeFilterButton => 'Filtros';

  @override
  String get homeClearFilter => 'Borrar filtro';

  @override
  String get homeFilterTitle => 'Filtra por tus preferencias';

  @override
  String get homeFilterTypeSection => 'Tipo';

  @override
  String get homeFilterApply => 'Aplicar';

  @override
  String get homeFilterCancel => 'Cancelar';

  @override
  String homeResultsFound(int count) {
    return 'Se han encontrado $count resultados';
  }

  @override
  String get typeGrass => 'Planta';

  @override
  String get typeFire => 'Fuego';

  @override
  String get typeWater => 'Agua';

  @override
  String get typePoison => 'Veneno';

  @override
  String get typeElectric => 'Eléctrico';

  @override
  String get typeFlying => 'Volador';

  @override
  String get typeBug => 'Bicho';

  @override
  String get typePsychic => 'Psíquico';

  @override
  String get typeFighting => 'Lucha';

  @override
  String get typeRock => 'Roca';

  @override
  String get typeGround => 'Tierra';

  @override
  String get typeIce => 'Hielo';

  @override
  String get typeDragon => 'Dragón';

  @override
  String get typeFairy => 'Hada';

  @override
  String get typeDark => 'Siniestro';

  @override
  String get typeSteel => 'Acero';

  @override
  String get typeGhost => 'Fantasma';

  @override
  String get typeNormal => 'Normal';

  @override
  String get homeTabPokedex => 'Pokedex';

  @override
  String get homeTabRegions => 'Regiones';

  @override
  String get homeTabFavorites => 'Favoritos';

  @override
  String get homeTabProfile => 'Perfil';

  @override
  String pokemonDetailNumber(Object number) {
    return 'N°$number';
  }

  @override
  String get pokemonDetailWeightLabel => 'Peso';

  @override
  String get pokemonDetailHeightLabel => 'Altura';

  @override
  String get pokemonDetailBaseExperienceLabel => 'Experiencia base';

  @override
  String get pokemonDetailAbilitiesLabel => 'Habilidades';

  @override
  String get pokemonDetailNoData => 'Sin datos';

  @override
  String pokemonDetailWeightValue(Object value) {
    return '$value kg';
  }

  @override
  String pokemonDetailHeightValue(Object value) {
    return '$value m';
  }

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmptyTitle =>
      'No has marcado ningún Pokémon como favorito';

  @override
  String get favoritesEmptySubtitle =>
      'Haz clic en el ícono de corazón de tus Pokémon favoritos y aparecerán aquí.';

  @override
  String get comingSoonTitle => '¡Muy pronto disponible!';

  @override
  String get comingSoonSubtitle =>
      'Estamos trabajando para traerte esta sección. Vuelve más adelante para descubrir todas las novedades.';
}
