import 'package:pokedex_app/data/datasources/pokemon_remote_datasource.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  PokemonRepositoryImpl(this._datasource);

  final PokemonRemoteDatasource _datasource;

  @override
  Future<List<Pokemon>> getPokemonList({int limit = 20, int offset = 0}) async {
    final listResponse = await _datasource.fetchPokemonList(
      limit: limit,
      offset: offset,
    );
    final results = listResponse['results'] as List<dynamic>? ?? [];
    final details = await Future.wait(
      results.map((pokemon) {
        final name = pokemon['name'] as String;
        return _datasource.fetchPokemonDetail(name);
      }),
    );
    return details.map(Pokemon.fromJson).toList();
  }

  @override
  Future<Pokemon> getPokemonDetail(String name) async {
    final json = await _datasource.fetchPokemonDetail(name);
    return Pokemon.fromJson(json);
  }
}
