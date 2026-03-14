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

  /// Factory for deserializing from local storage (uses direct list format).
  factory Pokemon.fromStorageMap(Map<String, dynamic> json) {
    final abilities = json['abilities'];
    final types = json['types'];
    return Pokemon(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      abilities: abilities != null
          ? (abilities as List<dynamic>).map((e) => e as String).toList()
          : const [],
      types: types != null
          ? (types as List<dynamic>).map((e) => e as String).toList()
          : const [],
      height: (json['height'] as num?)?.toInt(),
      weight: (json['weight'] as num?)?.toInt(),
      baseExperience: (json['base_experience'] as num?)?.toInt(),
    );
  }
}

List<String> _extractTypes(dynamic types) {
  final list = (types as List<dynamic>?) ?? [];
  return list.map((type) {
    final typeMap =
        (type as Map<String, dynamic>)['type'] as Map<String, dynamic>;
    return typeMap['name'] as String;
  }).toList();
}

List<String> _extractAbilities(dynamic abilities) {
  final list = (abilities as List<dynamic>?) ?? [];
  return list
      .where(
        (ability) => !((ability as Map<String, dynamic>)['is_hidden'] as bool),
      )
      .map((ability) {
        final abilityMap =
            (ability as Map<String, dynamic>)['ability']
                as Map<String, dynamic>;
        return abilityMap['name'] as String;
      })
      .toList();
}
