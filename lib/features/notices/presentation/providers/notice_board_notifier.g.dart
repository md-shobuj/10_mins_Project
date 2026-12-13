// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeBoardNotifier)
const noticeBoardProvider = NoticeBoardNotifierProvider._();

final class NoticeBoardNotifierProvider
    extends $AsyncNotifierProvider<NoticeBoardNotifier, NoticeBoardState> {
  const NoticeBoardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noAutoRetry,
        name: r'noticeBoardProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardNotifierHash();

  @$internal
  @override
  NoticeBoardNotifier create() => NoticeBoardNotifier();
}

String _$noticeBoardNotifierHash() =>
    r'8bf8d3e99e88c97e1b109a5a3ceb02d711af5867';

abstract class _$NoticeBoardNotifier extends $AsyncNotifier<NoticeBoardState> {
  FutureOr<NoticeBoardState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<NoticeBoardState>, NoticeBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoardState>, NoticeBoardState>,
              AsyncValue<NoticeBoardState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
