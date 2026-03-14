import 'dart:convert';

import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _favoritesKey = 'favorites';

abstract interface class FavoritesLocalDatasource {
  Future<List<Pokemon>> getFavorites();
  Future<void> addFavorite(Pokemon pokemon);
  Future<void> removeFavorite(int id);
}

class FavoritesLocalDatasourceImpl implements FavoritesLocalDatasource {
  FavoritesLocalDatasourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<Pokemon>> getFavorites() async {
    final json = _prefs.getString(_favoritesKey);
    if (json == null || json.isEmpty) return [];

    final list = jsonDecode(json) as List<dynamic>?;
    if (list == null) return [];

    return list
        .map((e) => Pokemon.fromStorageMap(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> addFavorite(Pokemon pokemon) async {
    final favorites = await getFavorites();
    if (favorites.any((p) => p.id == pokemon.id)) return;

    final updated = [...favorites, pokemon];
    await _save(updated);
  }

  @override
  Future<void> removeFavorite(int id) async {
    final favorites = await getFavorites();
    final updated = favorites.where((p) => p.id != id).toList();
    await _save(updated);
  }

  Future<void> _save(List<Pokemon> favorites) async {
    final list = favorites.map((p) => p.toJson()).toList();
    await _prefs.setString(_favoritesKey, jsonEncode(list));
  }
}
