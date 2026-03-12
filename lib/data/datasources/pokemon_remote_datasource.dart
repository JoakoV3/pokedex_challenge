abstract interface class PokemonRemoteDatasource {
  Future<Map<String, dynamic>> fetchPokemonList({
    required int limit,
    required int offset,
  });
  Future<Map<String, dynamic>> fetchPokemonDetail(String name);
}
