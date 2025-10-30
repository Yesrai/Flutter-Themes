import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'theme/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';

/// Punto de entrada principal de la aplicación Flutter
/// Configura Provider para gestión de estado y temas dinámicos
void main() {
  runApp(const MyApp());
}

/// Widget raíz de la aplicación con configuración completa de temas y autenticación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => AuthProvider()),
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, themeProvider, authProvider, child) {
          return MaterialApp(
            title: 'Flutter Themes Responsive',
            debugShowCheckedModeBanner: false,
            
            // Configuración de temas dinámicos
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            
            // Configuración responsive para diferentes dispositivos
            builder: (context, child) {
              return MediaQuery(
                // Asegurar que el texto sea escalable pero dentro de límites razonables
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(
                    MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.3),
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
            
            // Página inicial basada en estado de autenticación
            home: authProvider.isAuthenticated ? const HomePage() : const LoginPage(),
            
            // Configuración de rutas
            routes: {
              '/home': (context) => const HomePage(),
              '/login': (context) => const LoginPage(),
            },
            
            // Configuración adicional para mejor UX
            scrollBehavior: const CustomScrollBehavior(),
          );
        },
      ),
    );
  }
}

/// Comportamiento de scroll personalizado para mejor experiencia cross-platform
class CustomScrollBehavior extends ScrollBehavior {
  const CustomScrollBehavior();

  @override
  Widget buildScrollbar(BuildContext context, Widget child, ScrollableDetails details) {
    // Mostrar scrollbar en todas las plataformas para mejor UX
    return Scrollbar(
      controller: details.controller,
      child: child,
    );
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    // Usar física de scroll bouncing en todas las plataformas
    return const BouncingScrollPhysics();
  }
}