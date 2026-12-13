import 'package:notice_101/core/debug/mock_debug_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mock_debug_controller.g.dart';

@Riverpod(keepAlive: true)
class MockDebugController extends _$MockDebugController {
  @override
  MockDebugState build() => const MockDebugState();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setForceEmptyOnce(bool value) {
    state = state.copyWith(forceEmptyOnce: value);
  }

  void setUseSpecFiveSecondDelay(bool value) {
    state = state.copyWith(useSpecFiveSecondDelay: value);
  }

  Duration get currentFetchDelay => state.fetchDelay;

  Duration get currentMutationDelay => state.mutationDelay;

  /// Returns whether the next load should fail and atomically resets the flag
  /// so a subsequent Retry succeeds cleanly.
  bool consumeFailNextLoad() {
    if (!state.failNextLoadOnce) return false;
    state = state.copyWith(failNextLoadOnce: false);
    return true;
  }

  /// Returns whether the next save should fail and atomically resets the flag
  /// so a subsequent Retry succeeds cleanly.
  bool consumeFailNextSave() {
    if (!state.failNextSaveOnce) return false;
    state = state.copyWith(failNextSaveOnce: false);
    return true;
  }

  /// Returns whether the next load should return an empty list and resets.
  bool consumeForceEmpty() {
    if (!state.forceEmptyOnce) return false;
    state = state.copyWith(forceEmptyOnce: false);
    return true;
  }
}
