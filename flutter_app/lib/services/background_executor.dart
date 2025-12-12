/// Background Execution Service
/// Dart wrapper for Android foreground service
library;

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Service for running patches in the background with notifications
class BackgroundExecutionService {
  static const MethodChannel _channel = MethodChannel(
    'com.patchparser/executor_service',
  );

  /// Check if background execution is available
  static bool get isAvailable => Platform.isAndroid;

  /// Start the foreground service for patch execution
  static Future<void> start({
    required String patchName,
    required int totalBlocks,
  }) async {
    if (!isAvailable) return;

    try {
      await _channel.invokeMethod('startService', {
        'patchName': patchName,
        'totalBlocks': totalBlocks,
      });
    } catch (e) {
      debugPrint('Failed to start background service: $e');
    }
  }

  /// Update execution progress in the notification
  static Future<void> updateProgress({
    required int blockIndex,
    required String blockName,
  }) async {
    if (!isAvailable) return;

    try {
      await _channel.invokeMethod('updateProgress', {
        'blockIndex': blockIndex,
        'blockName': blockName,
      });
    } catch (e) {
      debugPrint('Failed to update progress: $e');
    }
  }

  /// Complete the execution and update notification
  static Future<void> complete({
    required bool success,
    required String summary,
  }) async {
    if (!isAvailable) return;

    try {
      await _channel.invokeMethod('completeExecution', {
        'success': success,
        'summary': summary,
      });
    } catch (e) {
      debugPrint('Failed to complete execution: $e');
    }
  }

  /// Stop the foreground service
  static Future<void> stop() async {
    if (!isAvailable) return;

    try {
      await _channel.invokeMethod('stopService');
    } catch (e) {
      debugPrint('Failed to stop service: $e');
    }
  }
}
