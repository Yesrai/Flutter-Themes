import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Clase que contiene todos los temas de la aplicación
/// Incluye temas claro y oscuro con colores personalizados y tipografía GoogleFonts
class AppTheme {
  // Colores personalizados para el tema claro - Paleta Rosada Estética
  static const Color _lightPrimary = Color(0xFFE91E63); // Rosa vibrante
  static const Color _lightSecondary = Color(0xFFF8BBD9); // Rosa pastel
  static const Color _lightSurface = Color(0xFFFFF0F5); // Rosa muy claro
  static const Color _lightError = Color(0xFFD81B60); // Rosa error
  static const Color _lightOnPrimary = Color(0xFFFFFFFF);
  static const Color _lightOnSecondary = Color(0xFF4A1A28);
  static const Color _lightOnSurface = Color(0xFF3E1A28);
  static const Color _lightOnError = Color(0xFFFFFFFF);

  // Colores personalizados para el tema oscuro - Paleta Rosada Oscura
  static const Color _darkPrimary = Color(0xFFFF6F9D); // Rosa claro para contraste
  static const Color _darkSecondary = Color(0xFFE1BEE7); // Lavanda rosado
  static const Color _darkSurface = Color(0xFF1A0F14); // Rosa muy oscuro
  static const Color _darkError = Color(0xFFFF5C93); // Rosa error claro
  static const Color _darkOnPrimary = Color(0xFF1A0A0F);
  static const Color _darkOnSecondary = Color(0xFF1A0A0F);
  static const Color _darkOnSurface = Color(0xFFF5E7ED);
  static const Color _darkOnError = Color(0xFF1A0A0F);

  /// Esquema de colores para el tema claro
  static const ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: _lightPrimary,
    onPrimary: _lightOnPrimary,
    secondary: _lightSecondary,
    onSecondary: _lightOnSecondary,
    error: _lightError,
    onError: _lightOnError,
    surface: _lightSurface,
    onSurface: _lightOnSurface,
  );

  /// Esquema de colores para el tema oscuro
  static const ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: _darkPrimary,
    onPrimary: _darkOnPrimary,
    secondary: _darkSecondary,
    onSecondary: _darkOnSecondary,
    error: _darkError,
    onError: _darkOnError,
    surface: _darkSurface,
    onSurface: _darkOnSurface,
  );

  /// Tema claro de la aplicación
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _lightColorScheme,
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: _lightOnSurface,
        displayColor: _lightOnSurface,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: _lightSurface,
        foregroundColor: _lightOnSurface,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _lightOnSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 4,
          shadowColor: _lightPrimary.withValues(alpha: 0.3), // Sombra rosada
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Más redondeado
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 6,
        shadowColor: _lightPrimary.withValues(alpha: 0.2), // Sombra rosada
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bordes más redondeados
        ),
        color: _lightSurface,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightPrimary;
          }
          return const Color(0xFFE1BEE7); // Rosa claro cuando no está seleccionado
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _lightPrimary.withValues(alpha: 0.5);
          }
          return const Color(0xFFF8BBD9); // Rosa pastel para track
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _lightPrimary, width: 2),
        ),
      ),
    );
  }

  /// Tema oscuro de la aplicación
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: _darkColorScheme,
      textTheme: GoogleFonts.interTextTheme().apply(
        bodyColor: _darkOnSurface,
        displayColor: _darkOnSurface,
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: _darkSurface,
        foregroundColor: _darkOnSurface,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: _darkOnSurface,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 4,
          shadowColor: _darkPrimary.withValues(alpha: 0.4), // Sombra rosada para tema oscuro
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Más redondeado
          ),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 6,
        shadowColor: _darkPrimary.withValues(alpha: 0.3), // Sombra rosada para tema oscuro
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bordes más redondeados
        ),
        color: _darkSurface,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkPrimary;
          }
          return const Color(0xFF8E4A5B); // Rosa oscuro cuando no está seleccionado
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _darkPrimary.withValues(alpha: 0.5);
          }
          return const Color(0xFF5D2E3A); // Rosa muy oscuro para track
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _darkPrimary, width: 2),
        ),
      ),
    );
  }
}