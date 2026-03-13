// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeSelectedTab)
final homeSelectedTabProvider = HomeSelectedTabProvider._();

final class HomeSelectedTabProvider
    extends $NotifierProvider<HomeSelectedTab, int> {
  HomeSelectedTabProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeSelectedTabProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeSelectedTabHash();

  @$internal
  @override
  HomeSelectedTab create() => HomeSelectedTab();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$homeSelectedTabHash() => r'945904fc508da61a5b580fc02fc279e930beddb0';

abstract class _$HomeSelectedTab extends $Notifier<int> {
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
