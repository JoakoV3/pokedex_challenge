import 'package:dio/dio.dart';

/// Fixtures para tests de Pokemon API (formato PokeAPI).
class PokemonFixtures {
  PokemonFixtures._();

  static final Map<String, dynamic> pokemonListJson = {
    'count': 1302,
    'next': 'https://pokeapi.co/api/v2/pokemon?offset=20&limit=20',
    'previous': null,
    'results': [
      {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
      {'name': 'ivysaur', 'url': 'https://pokeapi.co/api/v2/pokemon/2/'},
      {'name': 'venusaur', 'url': 'https://pokeapi.co/api/v2/pokemon/3/'},
    ],
  };

  static final Map<String, dynamic> pokemonDetailJson = {
    'id': 1,
    'name': 'bulbasaur',
    'height': 7,
    'weight': 69,
    'base_experience': 64,
    'types': [
      {
        'slot': 1,
        'type': {'name': 'grass', 'url': 'https://pokeapi.co/api/v2/type/12/'},
      },
      {
        'slot': 2,
        'type': {'name': 'poison', 'url': 'https://pokeapi.co/api/v2/type/4/'},
      },
    ],
    'abilities': [
      {
        'is_hidden': false,
        'ability': {'name': 'overgrow', 'url': '...'},
      },
      {
        'is_hidden': true,
        'ability': {'name': 'chlorophyll', 'url': '...'},
      },
    ],
    'sprites': {
      'front_default':
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/1.png',
    },
    'stats': [
      {
        'base_stat': 45,
        'stat': {'name': 'hp'},
      },
      {
        'base_stat': 49,
        'stat': {'name': 'attack'},
      },
      {
        'base_stat': 49,
        'stat': {'name': 'defense'},
      },
    ],
  };

  /// Crea un Response de Dio con data exitosa.
  static Response<T> createSuccessResponse<T>(T? data) {
    return Response<T>(
      requestOptions: RequestOptions(),
      data: data,
      statusCode: 200,
    );
  }
}
