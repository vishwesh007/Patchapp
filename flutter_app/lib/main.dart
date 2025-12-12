/// Main Entry - Code Editor Style App
library;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:patch_parser/screens/home_screen.dart';
import 'package:patch_parser/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppTheme.surfaceVariant,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  
  // Request permissions
  await _requestPermissions();
  
  runApp(const ProviderScope(child: PatchApp()));
}

Future<void> _requestPermissions() async {
  // Request storage permission
  if (await Permission.storage.isDenied) {
    await Permission.storage.request();
  }
  
  // Request manage external storage for Android 11+
  if (await Permission.manageExternalStorage.isDenied) {
    await Permission.manageExternalStorage.request();
  }
}

class PatchApp extends StatelessWidget {
  const PatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patch Parser',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeScreen(),
    );
  }
}
