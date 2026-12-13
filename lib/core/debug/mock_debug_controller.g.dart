// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mock_debug_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MockDebugController)
const mockDebugControllerProvider = MockDebugControllerProvider._();

final class MockDebugControllerProvider
    extends $NotifierProvider<MockDebugController, MockDebugState> {
  const MockDebugControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockDebugControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockDebugControllerHash();

  @$internal
  @override
  MockDebugController create() => MockDebugController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockDebugState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockDebugState>(value),
    );
  }
}

String _$mockDebugControllerHash() =>
    r'd865a3eaed355558f349e85b9854209383ce38b5';

abstract class _$MockDebugController extends $Notifier<MockDebugState> {
  MockDebugState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<MockDebugState, MockDebugState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MockDebugState, MockDebugState>,
              MockDebugState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
