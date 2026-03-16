import 'package:pokedex_app/data/datasources/favorites_local_datasource.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'favorites_provider.g.dart';

@riverpod
Future<SharedPreferences> sharedPreferences(Ref ref) async {
  ref.keepAlive();
  return SharedPreferences.getInstance();
}

@riverpod
Future<FavoritesLocalDatasource> favoritesLocalDatasource(Ref ref) async {
  ref.keepAlive();
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return FavoritesLocalDatasourceImpl(prefs);
}

@riverpod
class Favorites extends _$Favorites {
  @override
  Future<List<Pokemon>> build() async {
    final datasource = await ref.watch(favoritesLocalDatasourceProvider.future);
    return datasource.getFavorites();
  }

  Future<void> addFavorite(Pokemon pokemon) async {
    final datasource = await ref.read(favoritesLocalDatasourceProvider.future);
    await datasource.addFavorite(pokemon);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(datasource.getFavorites);
  }

  Future<void> removeFavorite(int id) async {
    final datasource = await ref.read(favoritesLocalDatasourceProvider.future);
    await datasource.removeFavorite(id);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(datasource.getFavorites);
  }
}
