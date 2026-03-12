import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon.freezed.dart';
part 'pokemon.g.dart';

@freezed
abstract class Pokemon with _$Pokemon {
  const factory Pokemon({
    required int id,
    required String name,
    @JsonKey(fromJson: _extractAbilities) required List<String> abilities,
    @JsonKey(fromJson: _extractTypes) required List<String> types,
    int? height,
    int? weight,
    @JsonKey(name: 'base_experience') int? baseExperience,
  }) = _Pokemon;

  factory Pokemon.fromJson(Map<String, dynamic> json) =>
      _$PokemonFromJson(json);
}

List<String> _extractTypes(List<Map<String, dynamic>> types) {
  return types.map((type) {
    final typeMap = type['type'] as Map<String, dynamic>;
    return typeMap['name'] as String;
  }).toList();
}

List<String> _extractAbilities(List<Map<String, dynamic>> abilities) {
  return abilities.where((ability) => !(ability['is_hidden'] as bool)).map((
    ability,
  ) {
    final abilityMap = ability['ability'] as Map<String, dynamic>;
    return abilityMap['name'] as String;
  }).toList();
}
