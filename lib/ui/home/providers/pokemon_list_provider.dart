import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/provider/pokemon_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_list_provider.g.dart';

const int pageSize = 20;

@riverpod
class PokemonListPaginator extends _$PokemonListPaginator {
  @override
  int build() => 0;

  void nextPage() => state += pageSize;
  void previousPage() => state -= pageSize;
  void reset() => state = 0;
}

@riverpod
Future<List<Pokemon>> pokemonList(Ref ref) async {
  final repository = ref.watch(pokemonRepositoryProvider);
  final offset = ref.watch(pokemonListPaginatorProvider);

  return repository.getPokemonList(
    offset: offset,
  );
}
