// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_datasource_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pokemonDatasource)
final pokemonDatasourceProvider = PokemonDatasourceProvider._();

final class PokemonDatasourceProvider
    extends
        $FunctionalProvider<
          PokemonRemoteDatasource,
          PokemonRemoteDatasource,
          PokemonRemoteDatasource
        >
    with $Provider<PokemonRemoteDatasource> {
  PokemonDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonDatasourceHash();

  @$internal
  @override
  $ProviderElement<PokemonRemoteDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PokemonRemoteDatasource create(Ref ref) {
    return pokemonDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PokemonRemoteDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PokemonRemoteDatasource>(value),
    );
  }
}

String _$pokemonDatasourceHash() => r'6303ea506506a88a8b130d8c15025ffee9605fd4';
