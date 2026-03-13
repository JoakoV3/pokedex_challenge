// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_tab_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MainSelectedTab)
final mainSelectedTabProvider = MainSelectedTabProvider._();

final class MainSelectedTabProvider
    extends $NotifierProvider<MainSelectedTab, int> {
  MainSelectedTabProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mainSelectedTabProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mainSelectedTabHash();

  @$internal
  @override
  MainSelectedTab create() => MainSelectedTab();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$mainSelectedTabHash() => r'aacf727fbde0dc3d239d27b91a5b692d8152a1bf';

abstract class _$MainSelectedTab extends $Notifier<int> {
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
