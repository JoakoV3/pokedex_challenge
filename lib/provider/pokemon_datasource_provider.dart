import 'package:pokedex_app/data/datasources/pokemon_remote_datasource.dart';
import 'package:pokedex_app/data/datasources/pokemon_remote_datasource_impl.dart';
import 'package:pokedex_app/provider/dio_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_datasource_provider.g.dart';

@riverpod
PokemonRemoteDatasource pokemonDatasource(Ref ref) {
  return PokemonRemoteDatasourceImpl(ref.watch(dioClientProvider));
}
