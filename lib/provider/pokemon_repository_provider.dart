import 'package:pokedex_app/data/repositories/pokemon_repository_impl.dart';
import 'package:pokedex_app/domain/repositories/pokemon_repository.dart';
import 'package:pokedex_app/provider/pokemon_datasource_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_repository_provider.g.dart';

@riverpod
PokemonRepository pokemonRepository(Ref ref) {
  return PokemonRepositoryImpl(ref.watch(pokemonDatasourceProvider));
}
