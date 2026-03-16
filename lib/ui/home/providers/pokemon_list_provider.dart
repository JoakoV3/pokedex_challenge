import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/provider/pokemon_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pokemon_list_provider.g.dart';

const int pageSize = 20;

/// Query de búsqueda por nombre.
@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void setQuery(String query) => state = query;
  void clear() => state = '';
}

// Tipos de Pokémon seleccionados para filtrar (multiselección).
@riverpod
class SelectedTypes extends _$SelectedTypes {
  @override
  List<String> build() => [];

  void toggle(String type) {
    if (state.contains(type)) {
      state = state.where((t) => t != type).toList();
    } else {
      state = [...state, type];
    }
  }

  void addTypes(List<String> types) => state = [...state, ...types];

  void clear() => state = [];
}

// Notifier que acumula Pokémon página a página.
/// Al cambiar filtros, el build() se re-ejecuta y reinicia el offset.
@riverpod
class PokemonListNotifier extends _$PokemonListNotifier {
  int _offset = 0;
  bool isLoadingMore = false;

  @override
  Future<List<Pokemon>> build() async {
    ref.keepAlive();
    _offset = 0;
    isLoadingMore = false;
    final repository = ref.watch(pokemonRepositoryProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final selectedTypes = ref.watch(selectedTypesProvider);

    final list = await repository.getPokemonList();
    return _applyFilters(list, searchQuery, selectedTypes);
  }

  /// Carga la siguiente página y la acumula al estado actual.
  Future<void> loadMore() async {
    if (isLoadingMore) return;
    final current = state.value;
    if (current == null || state.isLoading) return;

    await Future.delayed(const Duration(seconds: 2));

    isLoadingMore = true;
    try {
      final nextOffset = _offset + pageSize;
      final repository = ref.read(pokemonRepositoryProvider);
      final newPage = await repository.getPokemonList(offset: nextOffset);
      _offset = nextOffset;

      final filtered = _applyFilters(
        newPage,
        ref.read(searchQueryProvider),
        ref.read(selectedTypesProvider),
      );
      state = AsyncData([...current, ...filtered]);
    } on Exception catch (_) {
      state = AsyncData(current);
    } finally {
      isLoadingMore = false;
    }
  }

  List<Pokemon> _applyFilters(
    List<Pokemon> list,
    String searchQuery,
    List<String> selectedTypes,
  ) {
    var filtered = list;
    if (searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      filtered = filtered
          .where((p) => p.name.toLowerCase().contains(query))
          .toList();
    }
    if (selectedTypes.isNotEmpty) {
      filtered = filtered
          .where((p) => p.types.any(selectedTypes.contains))
          .toList();
    }
    return filtered;
  }
}
