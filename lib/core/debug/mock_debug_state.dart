import 'package:freezed_annotation/freezed_annotation.dart';

part 'mock_debug_state.freezed.dart';

/// Deterministic mock-API controls used to verify error, empty, rollback, and
/// loading states with zero random failures.
@freezed
abstract class MockDebugState with _$MockDebugState {
  const MockDebugState._();

  const factory MockDebugState({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool forceEmptyOnce,
    @Default(true) bool useSpecFiveSecondDelay,
  }) = _MockDebugState;

  Duration get fetchDelay => useSpecFiveSecondDelay
      ? const Duration(seconds: 5)
      : const Duration(milliseconds: 500);

  Duration get mutationDelay => const Duration(milliseconds: 450);

  bool get hasActiveOverride =>
      failNextLoadOnce || failNextSaveOnce || forceEmptyOnce;
}
