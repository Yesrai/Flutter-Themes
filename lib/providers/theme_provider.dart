import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider que maneja el estado del tema de la aplicación
/// Soporta ThemeMode.system, .light, y .dark con persistencia local
class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  
  ThemeMode _themeMode = ThemeMode.system;
  
  /// Obtiene el modo de tema actual
  ThemeMode get themeMode => _themeMode;
  
  /// Verifica si el tema actual es oscuro
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  
  /// Verifica si el tema actual es claro
  bool get isLightMode => _themeMode == ThemeMode.light;
  
  /// Verifica si el tema actual es automático del sistema
  bool get isSystemMode => _themeMode == ThemeMode.system;

  /// Constructor que carga las preferencias guardadas
  ThemeProvider() {
    _loadThemeMode();
  }

  /// Cambia el modo de tema y lo guarda en las preferencias
  Future<void> setThemeMode(ThemeMode themeMode) async {
    _themeMode = themeMode;
    notifyListeners();
    await _saveThemeMode();
  }

  /// Alterna entre modo claro y oscuro
  /// Si está en modo sistema, cambia a claro primero
  Future<void> toggleTheme() async {
    switch (_themeMode) {
      case ThemeMode.light:
        await setThemeMode(ThemeMode.dark);
        break;
      case ThemeMode.dark:
        await setThemeMode(ThemeMode.light);
        break;
      case ThemeMode.system:
        await setThemeMode(ThemeMode.light);
        break;
    }
  }

  /// Establece el tema en modo sistema
  Future<void> setSystemTheme() async {
    await setThemeMode(ThemeMode.system);
  }

  /// Establece el tema en modo claro
  Future<void> setLightTheme() async {
    await setThemeMode(ThemeMode.light);
  }

  /// Establece el tema en modo oscuro
  Future<void> setDarkTheme() async {
    await setThemeMode(ThemeMode.dark);
  }

  /// Carga el modo de tema guardado en las preferencias
  Future<void> _loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeModeString = prefs.getString(_themeKey);
      
      if (themeModeString != null) {
        _themeMode = _stringToThemeMode(themeModeString);
        notifyListeners();
      }
    } catch (e) {
      // Si hay error al cargar, usar tema del sistema por defecto
      _themeMode = ThemeMode.system;
    }
  }

  /// Guarda el modo de tema actual en las preferencias
  Future<void> _saveThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, _themeModeToString(_themeMode));
    } catch (e) {
      // Manejo silencioso del error de guardado
      debugPrint('Error saving theme mode: $e');
    }
  }

  /// Convierte ThemeMode a String para persistencia
  String _themeModeToString(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  /// Convierte String a ThemeMode desde persistencia
  ThemeMode _stringToThemeMode(String themeModeString) {
    switch (themeModeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }

  /// Obtiene una descripción textual del modo de tema actual
  String get themeModeDescription {
    switch (_themeMode) {
      case ThemeMode.light:
        return 'Tema Claro';
      case ThemeMode.dark:
        return 'Tema Oscuro';
      case ThemeMode.system:
        return 'Tema del Sistema';
    }
  }
}