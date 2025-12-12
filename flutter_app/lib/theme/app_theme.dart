/// App Theme - Code Editor Style
/// Inspired by Acode/Xed-Editor with professional dark theme
library;

import 'package:flutter/material.dart';

class AppTheme {
  // Core Colors - Acode/Xed inspired
  static const Color primary = Color(0xFF5C6BC0); // Indigo
  static const Color accent = Color(0xFF7C4DFF); // Purple accent
  static const Color surface = Color(0xFF1E1E1E); // VS Code dark
  static const Color surfaceVariant = Color(0xFF252526);
  static const Color background = Color(0xFF1E1E1E);
  static const Color card = Color(0xFF2D2D30);
  static const Color border = Color(0xFF3C3C3C);

  // Shape
  static const double radiusSm = 8;
  static const double radiusMd = 12;

  // Text colors
  static const Color onSurface = Color(0xFFD4D4D4);
  static const Color onSurfaceVariant = Color(0xFF9D9D9D);
  static const Color muted = Color(0xFF6D6D6D);

  // Status colors
  static const Color success = Color(0xFF4EC9B0);
  static const Color warning = Color(0xFFDCDC8B);
  static const Color error = Color(0xFFF14C4C);
  static const Color info = Color(0xFF569CD6);

  // Block type colors (syntax highlighting inspired)
  static const Map<String, Color> blockColors = {
    'EXECUTE_DEX': Color(0xFFC586C0), // Purple - keywords
    'MATCH_REPLACE': Color(0xFF569CD6), // Blue - functions
    'MATCH_ASSIGN': Color(0xFF4EC9B0), // Cyan - types
    'MATCH_GOTO': Color(0xFFDCDCAA), // Yellow - functions
    'GOTO': Color(0xFFCE9178), // Orange - strings
    'ADD_FILES': Color(0xFF6A9955), // Green - comments
    'REMOVE_FILES': Color(0xFFF14C4C), // Red - errors
    'SIGNATURE_REVISE': Color(0xFFD7BA7D), // Gold - annotations
  };

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: accent,
        surface: surface,
        error: error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: onSurface,
        onError: Colors.white,
        surfaceContainerHighest: card,
        surfaceContainerHigh: surfaceVariant,
        surfaceContainer: surfaceVariant,
      ),
      fontFamily: 'Roboto',

      splashFactory: InkSparkle.splashFactory,

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceVariant,
        foregroundColor: onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: onSurface,
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
        iconTheme: IconThemeData(color: onSurface, size: 22),
      ),

      // Drawer
      drawerTheme: const DrawerThemeData(
        backgroundColor: surfaceVariant,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(radiusMd),
            bottomRight: Radius.circular(radiusMd),
          ),
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          side: const BorderSide(color: border, width: 0.5),
        ),
      ),

      // Lists
      listTileTheme: const ListTileThemeData(
        dense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        minLeadingWidth: 24,
        iconColor: onSurfaceVariant,
        textColor: onSurface,
        titleTextStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        subtitleTextStyle: TextStyle(fontSize: 12, color: muted),
      ),

      // Input
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSm),
          borderSide: const BorderSide(color: primary, width: 1),
        ),
        hintStyle: const TextStyle(color: muted, fontSize: 14),
        labelStyle: const TextStyle(color: onSurfaceVariant, fontSize: 14),
      ),

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: onSurface,
          side: const BorderSide(color: border),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),

      // Bottom navigation
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceVariant,
        selectedItemColor: primary,
        unselectedItemColor: muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(fontSize: 11),
        unselectedLabelStyle: TextStyle(fontSize: 11),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: border,
        thickness: 0.5,
        space: 0,
      ),

      // Chips
      chipTheme: ChipThemeData(
        backgroundColor: surfaceVariant,
        labelStyle: const TextStyle(color: onSurface, fontSize: 12),
        side: const BorderSide(color: border, width: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSm),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: onSurface,
          backgroundColor: surfaceVariant,
          disabledBackgroundColor: surfaceVariant,
          disabledForegroundColor: muted,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceVariant,
        contentTextStyle: const TextStyle(color: onSurface, fontSize: 13),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: surfaceVariant,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        titleTextStyle: const TextStyle(
          color: onSurface,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(color: onSurface, fontSize: 13),
      ),

      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return primary.withAlpha(80);
          }
          return border;
        }),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return primary;
          return onSurfaceVariant;
        }),
      ),

      // Icons
      iconTheme: const IconThemeData(color: onSurfaceVariant, size: 20),

      // Text
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        titleSmall: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: onSurfaceVariant,
        ),
        bodyLarge: TextStyle(fontSize: 14, color: onSurface),
        bodyMedium: TextStyle(fontSize: 13, color: onSurface),
        bodySmall: TextStyle(fontSize: 12, color: onSurfaceVariant),
        labelSmall: TextStyle(fontSize: 11, color: muted, letterSpacing: 0.5),
      ),
    );
  }
}
