/// DEX Executor Service
/// Executes DEX files using Android's DexClassLoader
library;

import 'dart:io';
import 'package:flutter/services.dart';

/// Service to execute DEX files on Android
class DexExecutorService {
  static const MethodChannel _channel = MethodChannel(
    'com.patchparser/dex_executor',
  );

  /// Check if DEX execution is available
  static Future<bool> isAvailable() async {
    if (!Platform.isAndroid) {
      return false;
    }
    try {
      final result = await _channel.invokeMethod<bool>('isAvailable');
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Execute a DEX file
  ///
  /// Parameters:
  /// - [dexPath]: Path to the DEX file
  /// - [mainClass]: The main class to load (e.g., "anymy.sign.BinSignatureFix")
  /// - [entrance]: The method to call (e.g., "BinSignatureFix")
  /// - [workingDir]: Working directory for file operations
  /// - [param]: Optional parameter to pass to the method
  /// - [variables]: Optional map of variables from the patch context
  static Future<DexExecutionResult> executeDex({
    required String dexPath,
    required String mainClass,
    required String entrance,
    required String workingDir,
    dynamic param,
    Map<String, String>? variables,
  }) async {
    if (!Platform.isAndroid) {
      return DexExecutionResult.failure(
        'DEX execution only available on Android',
      );
    }

    try {
      final result = await _channel
          .invokeMethod<Map<dynamic, dynamic>>('executeDex', {
            'dexPath': dexPath,
            'mainClass': mainClass,
            'entrance': entrance,
            'workingDir': workingDir,
            'param': param?.toString(),
            'variables': variables ?? <String, String>{},
          });

      if (result != null) {
        return DexExecutionResult(
          success: result['success'] == true,
          output: result['output']?.toString(),
          error: result['error']?.toString(),
        );
      }

      return DexExecutionResult.failure('No result from DEX execution');
    } on PlatformException catch (e) {
      return DexExecutionResult.failure('Platform error: ${e.message}');
    } catch (e) {
      return DexExecutionResult.failure('Error: $e');
    }
  }

  /// Execute DEX as a fallback simulation when native execution is not available
  /// This simulates the execution for testing purposes
  static Future<DexExecutionResult> simulateDex({
    required String dexPath,
    required String mainClass,
    required String entrance,
    required String workingDir,
    dynamic param,
  }) async {
    // Simulate some common DEX operations based on known patch patterns
    if (mainClass.contains('BinSignatureFix')) {
      // This is AppClone's signature fix
      // In reality, it modifies package names and provider authorities
      return DexExecutionResult(
        success: true,
        output:
            'Simulated: $mainClass.$entrance(param: $param)\n'
            'Note: Real DEX execution requires Android runtime.',
      );
    }

    return DexExecutionResult(
      success: true,
      output: 'Simulated: $mainClass.$entrance()',
    );
  }
}

/// Result of DEX execution
class DexExecutionResult {
  final bool success;
  final String? output;
  final String? error;

  const DexExecutionResult({required this.success, this.output, this.error});

  factory DexExecutionResult.failure(String error) =>
      DexExecutionResult(success: false, error: error);
}
