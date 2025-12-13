/// Patch Collection - Manages patch blocks for building
/// Port of PCompiler's PatchCollection
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'patch_builder.dart';

/// Singleton collection managing all patch blocks
class PatchCollection {
  static final PatchCollection _instance = PatchCollection._();
  final Map<String, String> _patches = {};

  PatchCollection._();

  /// Get singleton instance
  static PatchCollection get instance => _instance;

  /// Set patch content for a tab
  void setItemAt(String tabTag, PatchBuilder builder) {
    _patches[tabTag] = builder.toString();
  }

  /// Set raw patch content for a tab
  void setRawItemAt(String tabTag, String content) {
    _patches[tabTag] = content;
  }

  /// Remove patch content for a tab
  void removeItemAt(String tabTag) {
    _patches.remove(tabTag);
  }

  /// Get patch content for a tab
  String? getItem(String tabTag) => _patches[tabTag];

  /// Check if tab has content
  bool hasItem(String tabTag) =>
      _patches.containsKey(tabTag) && _patches[tabTag]!.isNotEmpty;

  /// Get all tab tags
  List<String> get tags => _patches.keys.toList();

  /// Get all patches
  Map<String, String> get patches => Map.unmodifiable(_patches);

  /// Build final patch.txt content by concatenating all blocks
  String build() {
    final buffer = StringBuffer();
    for (final content in _patches.values) {
      buffer.write(content);
    }
    return buffer.toString();
  }

  /// Clear all patches
  void clear() => _patches.clear();

  /// Get total block count
  int get blockCount => _patches.length;

  /// Check if collection is empty
  bool get isEmpty => _patches.isEmpty;

  /// Check if collection has content
  bool get isNotEmpty => _patches.isNotEmpty;
}

/// Riverpod state notifier for patch collection
class PatchCollectionNotifier extends StateNotifier<Map<String, String>> {
  PatchCollectionNotifier() : super({});

  /// Set patch content for a tab
  void setItem(String tabId, PatchBuilder builder) {
    state = {...state, tabId: builder.toString()};
    // Sync with singleton
    PatchCollection.instance.setRawItemAt(tabId, builder.toString());
  }

  /// Set raw patch content for a tab
  void setRawItem(String tabId, String content) {
    state = {...state, tabId: content};
    PatchCollection.instance.setRawItemAt(tabId, content);
  }

  /// Remove patch content for a tab
  void removeItem(String tabId) {
    state = Map.from(state)..remove(tabId);
    PatchCollection.instance.removeItemAt(tabId);
  }

  /// Get patch content for a tab
  String? getItem(String tabId) => state[tabId];

  /// Check if tab has content
  bool hasItem(String tabId) =>
      state.containsKey(tabId) && state[tabId]!.isNotEmpty;

  /// Build final patch.txt content
  String build() {
    final buffer = StringBuffer();
    for (final content in state.values) {
      buffer.write(content);
    }
    return buffer.toString();
  }

  /// Clear all patches
  void clear() {
    state = {};
    PatchCollection.instance.clear();
  }

  /// Update from external map
  void updateAll(Map<String, String> patches) {
    state = Map.from(patches);
    for (final entry in patches.entries) {
      PatchCollection.instance.setRawItemAt(entry.key, entry.value);
    }
  }
}

/// Provider for patch collection state
final patchCollectionProvider =
    StateNotifierProvider<PatchCollectionNotifier, Map<String, String>>((ref) {
  return PatchCollectionNotifier();
});

/// Provider for built patch content
final builtPatchContentProvider = Provider<String>((ref) {
  final patches = ref.watch(patchCollectionProvider);
  final buffer = StringBuffer();
  for (final content in patches.values) {
    buffer.write(content);
  }
  return buffer.toString();
});

/// Provider for patch block count
final patchBlockCountProvider = Provider<int>((ref) {
  return ref.watch(patchCollectionProvider).length;
});
