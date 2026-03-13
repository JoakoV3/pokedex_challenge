// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PokemonListPaginator)
final pokemonListPaginatorProvider = PokemonListPaginatorProvider._();

final class PokemonListPaginatorProvider
    extends $NotifierProvider<PokemonListPaginator, int> {
  PokemonListPaginatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonListPaginatorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonListPaginatorHash();

  @$internal
  @override
  PokemonListPaginator create() => PokemonListPaginator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$pokemonListPaginatorHash() =>
    r'16f678dc6cc47067dffaf258b88931d740122bf2';

abstract class _$PokemonListPaginator extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(pokemonList)
final pokemonListProvider = PokemonListProvider._();

final class PokemonListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Pokemon>>,
          List<Pokemon>,
          FutureOr<List<Pokemon>>
        >
    with $FutureModifier<List<Pokemon>>, $FutureProvider<List<Pokemon>> {
  PokemonListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pokemonListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pokemonListHash();

  @$internal
  @override
  $FutureProviderElement<List<Pokemon>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Pokemon>> create(Ref ref) {
    return pokemonList(ref);
  }
}

String _$pokemonListHash() => r'92f3e22e869bb37da8624d03c3047eb37fa29e3d';
