import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_switch.dart';
import 'config_page.dart';

/// Página principal de la aplicación con diseño completamente responsive
/// Compatible con iPhone X y otros dispositivos, usando SafeArea
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, AuthProvider>(
      builder: (context, themeProvider, authProvider, child) {
        return Scaffold(
          appBar: _buildAppBar(context, themeProvider, authProvider),
          body: SafeArea(
            child: _buildBody(context, themeProvider, authProvider),
          ),
          floatingActionButton: _buildFAB(context),
        );
      },
    );
  }

  /// Construye el AppBar con switch de tema y menú de usuario
  PreferredSizeWidget _buildAppBar(BuildContext context, ThemeProvider themeProvider, AuthProvider authProvider) {
    return AppBar(
      title: const Text('Flutter Themes'),
      actions: [
        // Switch de tema
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CompactSwitch(
            value: themeProvider.isDarkMode,
            onChanged: (_) => themeProvider.toggleTheme(),
          ),
        ),
        // Menú de usuario
        PopupMenuButton<String>(
          icon: CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Text(
              authProvider.userName.isNotEmpty 
                ? authProvider.userName[0].toUpperCase()
                : 'U',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          onSelected: (String value) {
            if (value == 'logout') {
              _showLogoutDialog(context, authProvider);
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              enabled: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authProvider.userName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    authProvider.userEmail,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            const PopupMenuDivider(),
            const PopupMenuItem<String>(
              value: 'logout',
              child: Row(
                children: [
                  Icon(Icons.logout),
                  SizedBox(width: 12),
                  Text('Cerrar Sesión'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Construye el cuerpo principal con diseño adaptativo
  Widget _buildBody(BuildContext context, ThemeProvider themeProvider, AuthProvider authProvider) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determinar el tipo de diseño según el ancho disponible
        final isTablet = constraints.maxWidth > 600;
        final isPhone = constraints.maxWidth < 400;
        
        return SingleChildScrollView(
          padding: EdgeInsets.all(isPhone ? 12 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildWelcomeSection(context, authProvider, isTablet, isPhone),
              SizedBox(height: isPhone ? 16 : 24),
              _buildThemeControlSection(context, themeProvider, isTablet, isPhone),
            ],
          ),
        );
      },
    );
  }

  /// Sección de bienvenida adaptativa con información del usuario
  Widget _buildWelcomeSection(BuildContext context, AuthProvider authProvider, bool isTablet, bool isPhone) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isPhone ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: isPhone ? 20 : 24,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Text(
                    authProvider.userName.isNotEmpty 
                      ? authProvider.userName[0].toUpperCase()
                      : 'U',
                    style: TextStyle(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                      fontSize: isPhone ? 16 : 20,
                    ),
                  ),
                ),
                SizedBox(width: isPhone ? 12 : 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¡Hola, ${authProvider.userName}!',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: isPhone ? 20 : (isTablet ? 28 : 24),
                        ),
                      ),
                      Text(
                        authProvider.userEmail,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          fontSize: isPhone ? 14 : 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: isPhone ? 12 : 16),
            Text(
              'Esta página tiene una nueva función que es activar o desactivar el modo oscuro desde el switch en la parte superior derecha, hasta el button opción de configuración donde también puedes cambiar el tema de la aplicación.',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: isPhone ? 14 : 16,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Sección de control de temas
  Widget _buildThemeControlSection(
    BuildContext context, 
    ThemeProvider themeProvider, 
    bool isTablet, 
    bool isPhone
  ) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(isPhone ? 16 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Control de Tema',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: isPhone ? 18 : 20,
              ),
            ),
            SizedBox(height: isPhone ? 12 : 16),
            
            // Switch principal de tema
            CustomSwitch(
              value: themeProvider.isDarkMode,
              onChanged: (_) => themeProvider.toggleTheme(),
              title: 'Modo Oscuro',
              subtitle: 'Alterna entre tema claro y oscuro',
            ),
            
            const Divider(),
            
            // Indicador del tema actual
            _buildThemeIndicator(context, themeProvider, isPhone),
            
            SizedBox(height: isPhone ? 12 : 16),
            
            // Botones de tema
            _buildThemeButtons(context, themeProvider, isPhone),
          ],
        ),
      ),
    );
  }

  /// Indicador del tema actual
  Widget _buildThemeIndicator(BuildContext context, ThemeProvider themeProvider, bool isPhone) {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.all(isPhone ? 12 : 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: theme.colorScheme.onPrimaryContainer,
            size: isPhone ? 20 : 24,
          ),
          SizedBox(width: isPhone ? 8 : 12),
          Expanded(
            child: Text(
              'Tema actual: ${themeProvider.themeModeDescription}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w500,
                fontSize: isPhone ? 14 : 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Botones para cambio rápido de tema
  Widget _buildThemeButtons(BuildContext context, ThemeProvider themeProvider, bool isPhone) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isVeryNarrow = constraints.maxWidth < 300;
        
        return Column(
          children: [
            if (isVeryNarrow) ...[
              // Diseño vertical para pantallas muy estrechas
              _buildThemeButton(
                context, 
                'Claro', 
                Icons.light_mode, 
                () => themeProvider.setLightTheme(),
                themeProvider.isLightMode,
                isPhone,
              ),
              const SizedBox(height: 8),
              _buildThemeButton(
                context, 
                'Oscuro', 
                Icons.dark_mode, 
                () => themeProvider.setDarkTheme(),
                themeProvider.isDarkMode,
                isPhone,
              ),
            ] else ...[
              // Diseño horizontal normal
              Row(
                children: [
                  Expanded(
                    child: _buildThemeButton(
                      context, 
                      'Claro', 
                      Icons.light_mode, 
                      () => themeProvider.setLightTheme(),
                      themeProvider.isLightMode,
                      isPhone,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildThemeButton(
                      context, 
                      'Oscuro', 
                      Icons.dark_mode, 
                      () => themeProvider.setDarkTheme(),
                      themeProvider.isDarkMode,
                      isPhone,
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }

  /// Botón individual de tema
  Widget _buildThemeButton(
    BuildContext context, 
    String label, 
    IconData icon, 
    VoidCallback onPressed,
    bool isSelected,
    bool isPhone,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: isPhone ? 16 : 20),
      label: Text(
        label,
        style: TextStyle(fontSize: isPhone ? 12 : 14),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected 
          ? Theme.of(context).colorScheme.primary
          : null,
        foregroundColor: isSelected 
          ? Theme.of(context).colorScheme.onPrimary
          : null,
        padding: EdgeInsets.symmetric(
          horizontal: isPhone ? 8 : 12,
          vertical: isPhone ? 8 : 12,
        ),
      ),
    );
  }

  /// Sección de colores del tema
  Widget _buildColorsSection(BuildContext context, bool isTablet, bool isPhone) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    final colors = [
      {'name': 'Primary', 'color': colorScheme.primary},
      {'name': 'Secondary', 'color': colorScheme.secondary},
      {'name': 'Surface', 'color': colorScheme.surface},
      {'name': 'Error', 'color': colorScheme.error},
    ];

    return Card(
      child: Padding(
        padding: EdgeInsets.all(isPhone ? 16 : 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: isPhone ? 12 : 16),
            ...colors.map((colorData) => _buildColorRow(
              context, 
              colorData['name'] as String, 
              colorData['color'] as Color,
              isPhone,
            )),
          ],
        ),
      ),
    );
  }

  /// Fila individual de color
  Widget _buildColorRow(BuildContext context, String name, Color color, bool isPhone) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isPhone ? 6 : 8),
      child: Row(
        children: [
          Container(
            width: isPhone ? 24 : 32,
            height: isPhone ? 24 : 32,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
              ),
            ),
          ),
          SizedBox(width: isPhone ? 12 : 16),
          Expanded(
            child: Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: isPhone ? 14 : 16,
              ),
            ),
          ),
          Text(
            '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontFamily: 'monospace',
              fontSize: isPhone ? 12 : 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Floating Action Button para navegar a ConfigPage
  Widget _buildFAB(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ConfigPage()),
        );
      },
      icon: const Icon(Icons.settings),
      label: const Text('Configuración'),
    );
  }

  /// Muestra el diálogo de confirmación para cerrar sesión
  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que deseas cerrar tu sesión?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                authProvider.logout();
              },
              child: const Text('Cerrar Sesión'),
            ),
          ],
        );
      },
    );
  }
}