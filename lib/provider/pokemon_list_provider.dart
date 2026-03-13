import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/provider/pokemon_repository_provider.dart';

part 'pokemon_list_provider.g.dart';

@riverpod
Future<List<Pokemon>> pokemonList(Ref ref) async {
  final repository = ref.watch(pokemonRepositoryProvider);
  return repository.getPokemonList(limit: 50, offset: 0);
}
