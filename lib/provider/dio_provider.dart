import 'package:pokedex_app/core/network/dio_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dio_provider.g.dart';

@riverpod
DioClient dioClient(Ref ref) => DioClient();
