/// Patch Creator Providers
/// Riverpod state management for patch creation
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/models/patch_tab_config.dart';

/// State notifier for managing patch tabs
class PatchTabsNotifier extends StateNotifier<List<PatchTabConfig>> {
  PatchTabsNotifier() : super([]);

  /// Add a new tab
  void addTab(PatchTabConfig config) {
    state = [...state, config];
  }

  /// Add tab by type
  void addTabByType(PatchTabType type, {String? customTitle}) {
    final config = PatchTabConfig.create(type, customTitle: customTitle);
    state = [...state, config];
  }

  /// Remove tab at index
  void removeTab(int index) {
    if (index >= 0 && index < state.length) {
      state = [...state]..removeAt(index);
    }
  }

  /// Remove tab by ID
  void removeTabById(String id) {
    state = state.where((tab) => tab.id != id).toList();
  }

  /// Reorder tabs
  void reorderTabs(int oldIndex, int newIndex) {
    if (oldIndex < 0 ||
        oldIndex >= state.length ||
        newIndex < 0 ||
        newIndex >= state.length) {
      return;
    }

    final items = [...state];
    final item = items.removeAt(oldIndex);
    items.insert(newIndex > oldIndex ? newIndex - 1 : newIndex, item);
    state = items;
  }

  /// Update tab title
  void updateTabTitle(String id, String newTitle) {
    state = state.map((tab) {
      if (tab.id == id) {
        return tab.copyWith(customTitle: newTitle);
      }
      return tab;
    }).toList();
  }

  /// Clear all tabs
  void clear() {
    state = [];
  }

  /// Get tab by ID
  PatchTabConfig? getTabById(String id) {
    try {
      return state.firstWhere((tab) => tab.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Get tab index by ID
  int getTabIndexById(String id) {
    return state.indexWhere((tab) => tab.id == id);
  }

  /// Check if tab exists
  bool hasTab(String id) {
    return state.any((tab) => tab.id == id);
  }

  /// Get tabs by type
  List<PatchTabConfig> getTabsByType(PatchTabType type) {
    return state.where((tab) => tab.type == type).toList();
  }

  /// Initialize with default About tab
  void initializeWithAbout() {
    if (state.isEmpty) {
      addTabByType(PatchTabType.about);
    }
  }
}

/// Provider for patch tabs
final patchTabsProvider =
    StateNotifierProvider<PatchTabsNotifier, List<PatchTabConfig>>((ref) {
  return PatchTabsNotifier();
});

/// Provider for active tab index
final activeTabIndexProvider = StateProvider<int>((ref) => 0);

/// Provider for active tab
final activeTabProvider = Provider<PatchTabConfig?>((ref) {
  final tabs = ref.watch(patchTabsProvider);
  final index = ref.watch(activeTabIndexProvider);
  if (tabs.isEmpty || index < 0 || index >= tabs.length) {
    return null;
  }
  return tabs[index];
});

/// Build status enum
enum PatchBuildStatus {
  idle,
  building,
  success,
  error,
}

/// Build status state
class PatchBuildState {
  final PatchBuildStatus status;
  final String? message;
  final String? outputPath;
  final double progress;

  const PatchBuildState({
    this.status = PatchBuildStatus.idle,
    this.message,
    this.outputPath,
    this.progress = 0.0,
  });

  PatchBuildState copyWith({
    PatchBuildStatus? status,
    String? message,
    String? outputPath,
    double? progress,
  }) {
    return PatchBuildState(
      status: status ?? this.status,
      message: message ?? this.message,
      outputPath: outputPath ?? this.outputPath,
      progress: progress ?? this.progress,
    );
  }

  bool get isLoading => status == PatchBuildStatus.building;
  bool get isSuccess => status == PatchBuildStatus.success;
  bool get isError => status == PatchBuildStatus.error;
}

/// Provider for build status
final patchBuildStatusProvider = StateProvider<PatchBuildState>((ref) {
  return const PatchBuildState();
});

/// Provider for patch name
final patchNameProvider = StateProvider<String>((ref) => '');

/// Provider for patch author
final patchAuthorProvider = StateProvider<String>((ref) => '');

/// Provider for patch description
final patchDescriptionProvider = StateProvider<String>((ref) => '');

/// Provider for patch package filter
final patchPackageFilterProvider = StateProvider<String>((ref) => '*');

/// Provider for additional DEX files
final additionalDexFilesProvider = StateProvider<List<String>>((ref) => []);

/// Provider for additional resource files
final additionalResourceFilesProvider =
    StateProvider<List<String>>((ref) => []);
