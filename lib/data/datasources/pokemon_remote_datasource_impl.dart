import 'package:pokedex_app/core/network/dio_client.dart';
import 'package:pokedex_app/core/network/network_exceptions.dart';
import 'package:pokedex_app/data/datasources/pokemon_remote_datasource.dart';

class PokemonRemoteDatasourceImpl implements PokemonRemoteDatasource {
  PokemonRemoteDatasourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<Map<String, dynamic>> fetchPokemonList({
    required int limit,
    required int offset,
  }) async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      'pokemon',
      queryParameters: {'limit': limit, 'offset': offset},
    );
    final data = response.data;
    if (data == null) {
      throw BadResponseException(
        message: 'Empty response from pokemon list',
        statusCode: response.statusCode,
      );
    }
    return data;
  }

  @override
  Future<Map<String, dynamic>> fetchPokemonDetail(String name) async {
    final response = await _dioClient.get<Map<String, dynamic>>(
      'pokemon/$name',
    );
    final data = response.data;
    if (data == null) {
      throw BadResponseException(
        message: 'Empty response from pokemon detail',
        statusCode: response.statusCode,
      );
    }
    return data;
  }
}
