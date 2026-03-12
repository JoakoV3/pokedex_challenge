// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pokemon _$PokemonFromJson(Map<String, dynamic> json) => _Pokemon(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  abilities: _extractAbilities(json['abilities'] as List<Map<String, dynamic>>),
  types: _extractTypes(json['types'] as List<Map<String, dynamic>>),
  height: (json['height'] as num?)?.toInt(),
  weight: (json['weight'] as num?)?.toInt(),
  baseExperience: (json['base_experience'] as num?)?.toInt(),
);

Map<String, dynamic> _$PokemonToJson(_Pokemon instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'abilities': instance.abilities,
  'types': instance.types,
  'height': instance.height,
  'weight': instance.weight,
  'base_experience': instance.baseExperience,
};
