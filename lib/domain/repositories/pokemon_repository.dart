import 'package:pokedex_app/domain/models/pokemon.dart';

abstract interface class PokemonRepository {
  Future<List<Pokemon>> getPokemonList({int limit = 20, int offset = 0});
  Future<Pokemon> getPokemonDetail(String name);
}
