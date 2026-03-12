import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/network/dio_client.dart';
import 'package:pokedex_app/core/network/network_exceptions.dart';
import 'package:pokedex_app/data/datasources/pokemon_remote_datasource_impl.dart';

import '../../fixtures/pokemon_fixtures.dart';

class MockDioClient extends Mock implements DioClient {}

void main() {
  late PokemonRemoteDatasourceImpl datasource;
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
    datasource = PokemonRemoteDatasourceImpl(mockDioClient);
  });

  group('PokemonRemoteDatasource', () {
    group('fetchPokemonList', () {
      const limit = 20;
      const offset = 0;

      test(
        'debe retornar Map con count y results cuando la llamada es exitosa',
        () async {
          when(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': limit, 'offset': offset},
            ),
          ).thenAnswer(
            (_) async => PokemonFixtures.createSuccessResponse(
              PokemonFixtures.pokemonListJson,
            ),
          );

          final result = await datasource.fetchPokemonList(
            limit: limit,
            offset: offset,
          );

          expect(result, isA<Map<String, dynamic>>());
          expect(result['count'], 1302);
          expect(result['results'], isA<List<dynamic>>());
          expect((result['results'] as List).length, 3);
          expect(
            ((result['results'] as List).first as Map<String, dynamic>)['name'],
            'bulbasaur',
          );

          verify(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': limit, 'offset': offset},
            ),
          ).called(1);
        },
      );

      test(
        'debe lanzar BadResponseException cuando no devuelve datos',
        () async {
          when(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': limit, 'offset': offset},
            ),
          ).thenAnswer(
            (_) async => PokemonFixtures.createSuccessResponse(null),
          );

          expect(
            () => datasource.fetchPokemonList(limit: limit, offset: offset),
            throwsA(isA<BadResponseException>()),
          );
        },
      );

      test(
        'debe lanzar NoInternetConnectionException cuando falla la conexión',
        () async {
          when(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': limit, 'offset': offset},
            ),
          ).thenThrow(NoInternetConnectionException());

          expect(
            () => datasource.fetchPokemonList(limit: limit, offset: offset),
            throwsA(isA<NoInternetConnectionException>()),
          );

          verify(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': limit, 'offset': offset},
            ),
          ).called(1);
        },
      );

      test(
        'debe construir la URL correctamente con diferentes parámetros',
        () async {
          const customLimit = 50;
          const customOffset = 100;

          when(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': customLimit, 'offset': customOffset},
            ),
          ).thenAnswer(
            (_) async => PokemonFixtures.createSuccessResponse(
              PokemonFixtures.pokemonListJson,
            ),
          );

          await datasource.fetchPokemonList(
            limit: customLimit,
            offset: customOffset,
          );

          verify(
            () => mockDioClient.get<Map<String, dynamic>>(
              'pokemon',
              queryParameters: {'limit': customLimit, 'offset': customOffset},
            ),
          ).called(1);
        },
      );
    });

    group('fetchPokemonDetail', () {
      const pokemonName = 'bulbasaur';

      test(
        'debe retornar Map con datos del pokemon cuando la llamada es exitosa',
        () async {
          when(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).thenAnswer(
            (_) async => PokemonFixtures.createSuccessResponse(
              PokemonFixtures.pokemonDetailJson,
            ),
          );

          final result = await datasource.fetchPokemonDetail(pokemonName);

          expect(result, isA<Map<String, dynamic>>());
          expect(result['id'], 1);
          expect(result['name'], 'bulbasaur');
          expect(result['height'], 7);
          expect(result['weight'], 69);
          expect(result['types'], isA<List<dynamic>>());
          expect(result['abilities'], isA<List<dynamic>>());

          verify(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).called(1);
        },
      );

      test(
        'debe lanzar ConnectionTimeoutException cuando falla la conexión',
        () async {
          when(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).thenThrow(ConnectionTimeoutException());

          expect(
            () => datasource.fetchPokemonDetail(pokemonName),
            throwsA(isA<ConnectionTimeoutException>()),
          );

          verify(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).called(1);
        },
      );

      test(
        'debe lanzar BadResponseException cuando el servidor retorna error',
        () async {
          when(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).thenThrow(
            BadResponseException(message: 'Not Found', statusCode: 404),
          );

          expect(
            () => datasource.fetchPokemonDetail(pokemonName),
            throwsA(isA<BadResponseException>()),
          );

          verify(
            () =>
                mockDioClient.get<Map<String, dynamic>>('pokemon/$pokemonName'),
          ).called(1);
        },
      );

      test(
        'debe construir la URL correctamente con diferentes nombres',
        () async {
          const name = 'pikachu';

          when(
            () => mockDioClient.get<Map<String, dynamic>>('pokemon/$name'),
          ).thenAnswer(
            (_) async => PokemonFixtures.createSuccessResponse(
              PokemonFixtures.pokemonDetailJson,
            ),
          );

          await datasource.fetchPokemonDetail(name);

          verify(
            () => mockDioClient.get<Map<String, dynamic>>('pokemon/$name'),
          ).called(1);
        },
      );
    });
  });
}
