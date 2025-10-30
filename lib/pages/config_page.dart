import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/custom_switch.dart';

/// Página de configuración que demuestra el uso de Theme.of(context).copyWith()
/// para aplicar temas locales diferentes al tema global
class ConfigPage extends StatefulWidget {
  const ConfigPage({super.key});

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  bool _useCustomColors = false;
  bool _enableAnimations = true;
  bool _compactMode = false;
  double _borderRadius = 16.0;
  double _elevation = 4.0;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: _buildAppBar(context),
          body: SafeArea(
            child: _buildBody(context, themeProvider),
          ),
        );
      },
    );
  }

  /// AppBar con tema local personalizado
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    // Aplicar tema local personalizado solo al AppBar
    final customAppBar = AppBar(
      title: const Text('Configuración'),
      centerTitle: true,
      backgroundColor: _useCustomColors 
        ? Colors.deepPurple 
        : null,
      foregroundColor: _useCustomColors 
        ? Colors.white 
        : null,
      elevation: _elevation,
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: _resetSettings,
          tooltip: 'Restablecer configuración',
        ),
      ],
    );

    return customAppBar;
  }

  /// Cuerpo principal con diferentes secciones temáticas
  Widget _buildBody(BuildContext context, ThemeProvider themeProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCustomThemeSection(context),
          const SizedBox(height: 20),
          _buildSettingsSection(context),
          const SizedBox(height: 20),
          _buildButtonsSection(context),
          const SizedBox(height: 20),
          _buildCardsSection(context),
          const SizedBox(height: 20),
          _buildInputSection(context),
        ],
      ),
    );
  }

  /// Sección que demuestra colores personalizados
  Widget _buildCustomThemeSection(BuildContext context) {
    // Tema local con colores completamente personalizados
    final customTheme = Theme.of(context).copyWith(
      colorScheme: _useCustomColors 
        ? const ColorScheme.light(
            primary: Colors.deepPurple,
            secondary: Colors.amber,
            surface: Color(0xFFF3E5F5),
            onPrimary: Colors.white,
            onSecondary: Colors.black,
            onSurface: Colors.black87,
          )
        : null,
      cardTheme: Theme.of(context).cardTheme.copyWith(
        elevation: _elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
      ),
    );

    return Theme(
      data: customTheme,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.palette,
                    color: Theme.of(context).colorScheme.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tema Local Personalizado',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Esta sección usa Theme.of(context).copyWith() para aplicar colores y estilos diferentes al resto de la aplicación.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              CustomSwitch(
                value: _useCustomColors,
                onChanged: (value) {
                  setState(() {
                    _useCustomColors = value;
                  });
                },
                title: 'Usar Colores Personalizados',
                subtitle: 'Activa el esquema de colores morado/amarillo',
              ),
              if (_useCustomColors) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '🎨 ¡Tema personalizado activado! Nota cómo los colores son diferentes aquí.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// Sección de configuraciones generales
  Widget _buildSettingsSection(BuildContext context) {
    return Card(
      elevation: _elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Configuraciones',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            
            CustomSwitch(
              value: _enableAnimations,
              onChanged: (value) {
                setState(() {
                  _enableAnimations = value;
                });
              },
              title: 'Animaciones',
              subtitle: 'Habilitar transiciones suaves',
            ),
            
            const Divider(),
            
            CustomSwitch(
              value: _compactMode,
              onChanged: (value) {
                setState(() {
                  _compactMode = value;
                });
              },
              title: 'Modo Compacto',
              subtitle: 'Reducir espaciado y tamaños',
            ),
            
            const SizedBox(height: 20),
            
            // Control de radio de borde
            Text(
              'Radio de Borde: ${_borderRadius.round()}px',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Slider(
              value: _borderRadius,
              min: 0,
              max: 32,
              divisions: 16,
              onChanged: (value) {
                setState(() {
                  _borderRadius = value;
                });
              },
            ),
            
            const SizedBox(height: 16),
            
            // Control de elevación
            Text(
              'Elevación: ${_elevation.round()}px',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Slider(
              value: _elevation,
              min: 0,
              max: 12,
              divisions: 12,
              onChanged: (value) {
                setState(() {
                  _elevation = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Sección de botones con tema personalizado
  Widget _buildButtonsSection(BuildContext context) {
    // Tema local para botones con estilos específicos
    final buttonTheme = Theme.of(context).copyWith(
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: _elevation,
          padding: EdgeInsets.symmetric(
            horizontal: _compactMode ? 16 : 24,
            vertical: _compactMode ? 8 : 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_borderRadius),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: _compactMode ? 16 : 24,
            vertical: _compactMode ? 8 : 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_borderRadius),
          ),
        ),
      ),
    );

    return Theme(
      data: buttonTheme,
      child: Card(
        elevation: _elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Botones Personalizados',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton(
                    onPressed: () => _showSnackBar(context, 'Botón Elevado presionado'),
                    child: const Text('Elevado'),
                  ),
                  OutlinedButton(
                    onPressed: () => _showSnackBar(context, 'Botón Outline presionado'),
                    child: const Text('Outline'),
                  ),
                  TextButton(
                    onPressed: () => _showSnackBar(context, 'Botón de Texto presionado'),
                    child: const Text('Texto'),
                  ),
                  IconButton(
                    onPressed: () => _showSnackBar(context, 'Botón de Icono presionado'),
                    icon: const Icon(Icons.favorite),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Sección de tarjetas con diferentes elevaciones
  Widget _buildCardsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            'Tarjetas con Diferentes Estilos',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        
        LayoutBuilder(
          builder: (context, constraints) {
            final isNarrow = constraints.maxWidth < 600;
            
            if (isNarrow) {
              return Column(
                children: [
                  _buildSampleCard(context, 'Estilo Normal', 0),
                  const SizedBox(height: 12),
                  _buildSampleCard(context, 'Estilo Elevado', 1),
                  const SizedBox(height: 12),
                  _buildSampleCard(context, 'Estilo Destacado', 2),
                ],
              );
            } else {
              return Row(
                children: [
                  Expanded(child: _buildSampleCard(context, 'Normal', 0)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildSampleCard(context, 'Elevado', 1)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildSampleCard(context, 'Destacado', 2)),
                ],
              );
            }
          },
        ),
      ],
    );
  }

  /// Tarjeta de ejemplo con estilos personalizados
  Widget _buildSampleCard(BuildContext context, String title, int style) {
    final elevations = [2.0, 6.0, 12.0];
    final colors = [
      null,
      Theme.of(context).colorScheme.surfaceContainerHigh,
      Theme.of(context).colorScheme.primaryContainer,
    ];

    return Theme(
      data: Theme.of(context).copyWith(
        cardTheme: Theme.of(context).cardTheme.copyWith(
          elevation: elevations[style],
          color: colors[style],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_borderRadius),
          ),
        ),
      ),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(_compactMode ? 12 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: _compactMode ? 14 : 16,
                ),
              ),
              SizedBox(height: _compactMode ? 4 : 8),
              Text(
                'Ejemplo de tarjeta con elevación ${elevations[style]}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: _compactMode ? 12 : 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Sección de campos de entrada personalizados
  Widget _buildInputSection(BuildContext context) {
    final inputTheme = Theme.of(context).copyWith(
      inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
          borderSide: BorderSide(
            color: _useCustomColors ? Colors.deepPurple : Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: _compactMode ? 12 : 16,
          vertical: _compactMode ? 8 : 12,
        ),
      ),
    );

    return Theme(
      data: inputTheme,
      child: Card(
        elevation: _elevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Campos de Entrada',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  hintText: 'Ingresa tu nombre',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              
              const SizedBox(height: 16),
              
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'correo@ejemplo.com',
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              
              const SizedBox(height: 16),
              
              TextField(
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Comentarios',
                  hintText: 'Escribe tus comentarios aquí...',
                  alignLabelWithHint: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Muestra un SnackBar con mensaje
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_borderRadius),
        ),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  /// Restablece todas las configuraciones a sus valores por defecto
  void _resetSettings() {
    setState(() {
      _useCustomColors = false;
      _enableAnimations = true;
      _compactMode = false;
      _borderRadius = 16.0;
      _elevation = 4.0;
    });
    
    _showSnackBar(context, 'Configuración restablecida');
  }
}