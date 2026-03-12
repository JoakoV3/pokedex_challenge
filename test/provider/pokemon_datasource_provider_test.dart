import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex_app/core/network/dio_client.dart';
import 'package:pokedex_app/data/datasources/pokemon_remote_datasource.dart';
import 'package:pokedex_app/data/datasources/pokemon_remote_datasource_impl.dart';
import 'package:pokedex_app/provider/dio_provider.dart';
import 'package:pokedex_app/provider/pokemon_datasource_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockDioClient extends Mock implements DioClient {}

void main() {
  late MockDioClient mockDioClient;

  setUp(() {
    mockDioClient = MockDioClient();
  });

  group('pokemonDatasourceProvider', () {
    test('debe retornar PokemonRemoteDatasourceImpl', () {
      final container = ProviderContainer(
        overrides: [
          dioClientProvider.overrideWithValue(mockDioClient),
        ],
      );

      addTearDown(container.dispose);

      final datasource = container.read(pokemonDatasourceProvider);

      expect(datasource, isA<PokemonRemoteDatasource>());
      expect(datasource, isA<PokemonRemoteDatasourceImpl>());
    });

    test('debe proveer la misma instancia en lecturas consecutivas', () {
      final container = ProviderContainer(
        overrides: [
          dioClientProvider.overrideWithValue(mockDioClient),
        ],
      );

      addTearDown(container.dispose);

      final first = container.read(pokemonDatasourceProvider);
      final second = container.read(pokemonDatasourceProvider);

      expect(identical(first, second), isTrue);
    });
  });
}
