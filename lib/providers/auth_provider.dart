import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider que maneja la autenticación de la aplicación
/// Incluye login/logout con persistencia local
class AuthProvider extends ChangeNotifier {
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userEmailKey = 'user_email';
  
  bool _isAuthenticated = false;
  String _userEmail = '';
  bool _isLoading = false;

  // Credenciales predefinidas (en una app real, esto vendría de un servidor)
  final Map<String, String> _validCredentials = {
    'admin@flutter.com': 'admin123',
    'user@flutter.com': 'user123',
    'demo@flutter.com': 'demo123',
  };

  /// Getters
  bool get isAuthenticated => _isAuthenticated;
  String get userEmail => _userEmail;
  bool get isLoading => _isLoading;
  
  /// Constructor que verifica el estado de autenticación guardado
  AuthProvider() {
    _loadAuthState();
  }

  /// Intenta hacer login con email y contraseña
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    
    // Simular delay de red
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Verificar credenciales
    if (_validCredentials.containsKey(email) && 
        _validCredentials[email] == password) {
      
      _isAuthenticated = true;
      _userEmail = email;
      
      // Guardar estado de autenticación
      await _saveAuthState();
      
      _setLoading(false);
      notifyListeners();
      return true;
    } else {
      _setLoading(false);
      return false;
    }
  }

  /// Cierra la sesión del usuario
  Future<void> logout() async {
    _isAuthenticated = false;
    _userEmail = '';
    
    // Limpiar datos guardados
    await _clearAuthState();
    
    notifyListeners();
  }

  /// Verifica si las credenciales son válidas sin hacer login
  bool validateCredentials(String email, String password) {
    return _validCredentials.containsKey(email) && 
           _validCredentials[email] == password;
  }

  /// Obtiene la lista de emails válidos para mostrar ayuda
  List<String> getValidEmails() {
    return _validCredentials.keys.toList();
  }

  /// Obtiene la contraseña para un email específico (solo para demo)
  String? getPasswordForEmail(String email) {
    return _validCredentials[email];
  }

  /// Establece el estado de carga
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Carga el estado de autenticación desde SharedPreferences
  Future<void> _loadAuthState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isAuthenticated = prefs.getBool(_isLoggedInKey) ?? false;
      _userEmail = prefs.getString(_userEmailKey) ?? '';
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading auth state: $e');
      _isAuthenticated = false;
      _userEmail = '';
    }
  }

  /// Guarda el estado de autenticación en SharedPreferences
  Future<void> _saveAuthState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_isLoggedInKey, _isAuthenticated);
      await prefs.setString(_userEmailKey, _userEmail);
    } catch (e) {
      debugPrint('Error saving auth state: $e');
    }
  }

  /// Limpia el estado de autenticación de SharedPreferences
  Future<void> _clearAuthState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_isLoggedInKey);
      await prefs.remove(_userEmailKey);
    } catch (e) {
      debugPrint('Error clearing auth state: $e');
    }
  }

  /// Obtiene el nombre de usuario a partir del email
  String get userName {
    if (_userEmail.isEmpty) return '';
    return _userEmail.split('@').first.capitalizeFirst();
  }
}

/// Extensión para capitalizar la primera letra
extension StringExtension on String {
  String capitalizeFirst() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}