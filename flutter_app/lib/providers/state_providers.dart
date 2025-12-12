/// State Providers
/// Riverpod providers for app state management
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/services/patch_loader.dart';

/// Sample patches for demo (fallback if no patches directory exists)
final samplePatches = <PatchFile>[];

/// Patches directory provider (configurable)
final patchesDirProvider = StateProvider<String>((ref) => '');

/// Patches list notifier
class PatchesNotifier extends StateNotifier<List<PatchFile>> {
  PatchesNotifier() : super([]);

  void setPatches(List<PatchFile> patches) {
    state = patches;
  }

  void addPatch(PatchFile patch) {
    state = [...state, patch];
  }

  void removePatch(int index) {
    if (index >= 0 && index < state.length) {
      state = [...state]..removeAt(index);
    }
  }

  void clearAll() {
    state = [];
  }

  Future<int> loadFromDirectory(String dir) async {
    final patches = await PatchLoaderService.loadAllPatches(dir);
    state = patches;
    return patches.length;
  }

  Future<int> loadBundledPatches() async {
    final patches = await PatchLoaderService.loadBundledPatches();
    state = patches;
    return patches.length;
  }
}

/// Patches list provider
final patchesProvider = StateNotifierProvider<PatchesNotifier, List<PatchFile>>(
  (ref) => PatchesNotifier(),
);

/// Selected patch index provider
final selectedPatchIndexProvider = StateProvider<int?>((ref) => null);

/// Selected patch provider (computed)
final selectedPatchProvider = Provider<PatchFile?>((ref) {
  final index = ref.watch(selectedPatchIndexProvider);
  final patches = ref.watch(patchesProvider);
  if (index == null || index < 0 || index >= patches.length) return null;
  return patches[index];
});

/// Working directory provider
final workingDirProvider = StateProvider<String>((ref) => '');

/// Dry run mode provider
final dryRunProvider = StateProvider<bool>((ref) => true);

/// Execution state
enum ExecutionStatus { idle, running, success, error }

class ExecutionState {
  final ExecutionStatus status;
  final List<String> logs;
  final ExecutionSummary? summary;

  const ExecutionState({
    this.status = ExecutionStatus.idle,
    this.logs = const [],
    this.summary,
  });

  ExecutionState copyWith({
    ExecutionStatus? status,
    List<String>? logs,
    ExecutionSummary? summary,
  }) {
    return ExecutionState(
      status: status ?? this.status,
      logs: logs ?? this.logs,
      summary: summary ?? this.summary,
    );
  }
}

/// Execution state notifier
class ExecutionNotifier extends StateNotifier<ExecutionState> {
  ExecutionNotifier() : super(const ExecutionState());

  void setRunning() {
    state = ExecutionState(status: ExecutionStatus.running, logs: []);
  }

  void addLog(String message, String level) {
    state = state.copyWith(logs: [...state.logs, '[$level] $message']);
  }

  void setComplete(ExecutionSummary summary) {
    state = state.copyWith(
      status: summary.success ? ExecutionStatus.success : ExecutionStatus.error,
      summary: summary,
    );
  }

  void reset() {
    state = const ExecutionState();
  }
}

final executionProvider =
    StateNotifierProvider<ExecutionNotifier, ExecutionState>(
      (ref) => ExecutionNotifier(),
    );
