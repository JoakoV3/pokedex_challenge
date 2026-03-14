// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Query de búsqueda por nombre.

@ProviderFor(SearchQuery)
final searchQueryProvider = SearchQueryProvider._();

/// Query de búsqueda por nombre.
final class SearchQueryProvider extends $NotifierProvider<SearchQuery, String> {
  /// Query de búsqueda por nombre.
  SearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchQueryHash();

  @$internal
  @override
  SearchQuery create() => SearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$searchQueryHash() => r'6d206610b9f34239a1e99e238a6f7acd6d274890';

/// Query de búsqueda por nombre.

abstract class _$SearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(SelectedTypes)
final selectedTypesProvider = SelectedTypesProvider._();

final class SelectedTypesProvider
    extends $NotifierProvider<SelectedTypes, List<String>> {
  SelectedTypesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedTypesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedTypesHash();

  @$internal
  @override
  SelectedTypes create() => SelectedTypes();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$selectedTypesHash() => r'5a72b929b48a09e3342a1508255ba7887379d5e8';

abstract class _$SelectedTypes extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Al cambiar filtros, el build() se re-ejecuta y reinicia el offset.

@ProviderFor(PokemonListNotifier)
final pokemonListProvider = PokemonListNotifierProvider._();

/// Al cambiar filtros, el build() se re-ejecuta y reinicia el offset.
final class PokemonListNotifierProvider
    extends $AsyncNotifierProvider<PokemonListNotifier, List<Pokemon>> {
  /// Al cambiar filtros, el build() se re-ejecuta y reinicia el offset.
  PokemonListNotifierProvider._()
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
  String debugGetCreateSourceHash() => _$pokemonListNotifierHash();

  @$internal
  @override
  PokemonListNotifier create() => PokemonListNotifier();
}

String _$pokemonListNotifierHash() =>
    r'3e90226219fba73251142a7e3f2517a3d2356ee2';

/// Al cambiar filtros, el build() se re-ejecuta y reinicia el offset.

abstract class _$PokemonListNotifier extends $AsyncNotifier<List<Pokemon>> {
  FutureOr<List<Pokemon>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Pokemon>>, List<Pokemon>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Pokemon>>, List<Pokemon>>,
              AsyncValue<List<Pokemon>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
