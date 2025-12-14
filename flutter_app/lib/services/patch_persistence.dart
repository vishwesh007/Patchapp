/// Patch Persistence Service
/// Persists loaded patch file paths using SharedPreferences
library;

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service to persist and retrieve loaded patch file paths
class PatchPersistenceService {
  static const _key = 'loaded_patch_paths';
  
  /// Save list of loaded patch file paths
  static Future<void> savePatchPaths(List<String> paths) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = jsonEncode(paths);
      await prefs.setString(_key, jsonString);
      debugPrint('[PatchPersistence] Saved ${paths.length} patch paths');
    } catch (e) {
      debugPrint('[PatchPersistence] Error saving paths: $e');
    }
  }
  
  /// Add a single patch path to the persisted list
  static Future<void> addPatchPath(String path) async {
    try {
      final paths = await loadPatchPaths();
      if (!paths.contains(path)) {
        paths.add(path);
        await savePatchPaths(paths);
        debugPrint('[PatchPersistence] Added patch path: $path');
      }
    } catch (e) {
      debugPrint('[PatchPersistence] Error adding path: $e');
    }
  }
  
  /// Remove a patch path from the persisted list
  static Future<void> removePatchPath(String path) async {
    try {
      final paths = await loadPatchPaths();
      paths.remove(path);
      await savePatchPaths(paths);
      debugPrint('[PatchPersistence] Removed patch path: $path');
    } catch (e) {
      debugPrint('[PatchPersistence] Error removing path: $e');
    }
  }
  
  /// Load all persisted patch file paths
  static Future<List<String>> loadPatchPaths() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_key);
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }
      final List<dynamic> decoded = jsonDecode(jsonString);
      final paths = decoded.cast<String>().toList();
      debugPrint('[PatchPersistence] Loaded ${paths.length} patch paths');
      return paths;
    } catch (e) {
      debugPrint('[PatchPersistence] Error loading paths: $e');
      return [];
    }
  }
  
  /// Clear all persisted patch paths
  static Future<void> clearPatchPaths() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
      debugPrint('[PatchPersistence] Cleared all patch paths');
    } catch (e) {
      debugPrint('[PatchPersistence] Error clearing paths: $e');
    }
  }
}
