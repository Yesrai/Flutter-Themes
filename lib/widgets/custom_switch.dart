import 'package:flutter/material.dart';

/// Widget Switch personalizado con animaciones y diseño adaptativo
/// Compatible con diferentes tamaños de pantalla y temas
class CustomSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? title;
  final String? subtitle;
  final bool isEnabled;
  final Color? activeColor;
  final Color? inactiveColor;
  final double scale;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.title,
    this.subtitle,
    this.isEnabled = true,
    this.activeColor,
    this.inactiveColor,
    this.scale = 1.0,
  });

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!widget.isEnabled) return;
    
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    
    widget.onChanged(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Escala adaptativa basada en el ancho de pantalla
    final adaptiveScale = screenWidth < 600 ? 0.9 : 1.0;
    final finalScale = widget.scale * adaptiveScale;

    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value * finalScale,
          child: _buildSwitchContent(theme),
        );
      },
    );
  }

  Widget _buildSwitchContent(ThemeData theme) {
    // Si no hay título, mostrar solo el switch
    if (widget.title == null) {
      return _buildSwitch(theme);
    }

    // Diseño responsivo para switch con título
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 300;
        
        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: _handleTap,
            child: Padding(
              padding: EdgeInsets.all(isCompact ? 12 : 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.title!,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: isCompact ? 14 : 16,
                          ),
                        ),
                        if (widget.subtitle != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            widget.subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              fontSize: isCompact ? 12 : 14,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  _buildSwitch(theme),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSwitch(ThemeData theme) {
    // Colores rosados por defecto si no se especifican
    final defaultActiveColor = widget.activeColor ?? const Color(0xFFE91E63);
    final defaultInactiveColor = widget.inactiveColor ?? const Color(0xFFF8BBD9);
    
    return Transform.scale(
      scale: MediaQuery.of(context).size.width < 400 ? 0.8 : 1.0,
      child: Switch.adaptive(
        value: widget.value,
        onChanged: widget.isEnabled ? widget.onChanged : null,
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return defaultActiveColor;
          }
          return defaultInactiveColor;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return defaultActiveColor.withValues(alpha: 0.5);
          }
          return const Color(0xFFE1BEE7).withValues(alpha: 0.6); // Rosa pastel para track inactivo
        }),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}

/// Switch simple sin título para uso en AppBar u otros lugares compactos
class CompactSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;
  final bool isEnabled;

  const CompactSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return CustomSwitch(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor,
      isEnabled: isEnabled,
      scale: 0.8,
    );
  }
}