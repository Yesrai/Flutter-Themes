import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/custom_switch.dart';

/// Página de login responsive con validación de credenciales
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _obscurePassword = true;
  bool _rememberMe = false;
  String? _errorMessage;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, ThemeProvider>(
      builder: (context, authProvider, themeProvider, child) {
        return Scaffold(
          body: SafeArea(
            child: _buildBody(context, authProvider, themeProvider),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, AuthProvider authProvider, ThemeProvider themeProvider) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;
        final isPhone = constraints.maxWidth < 400;

        return Container(
          decoration: _buildBackgroundGradient(context),
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(isPhone ? 16 : 24),
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: _buildLoginCard(context, authProvider, themeProvider, isTablet, isPhone),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  BoxDecoration _buildBackgroundGradient(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
          ? [
              const Color(0xFF1A1A2E),
              const Color(0xFF16213E),
              const Color(0xFF0F3460),
            ]
          : [
              const Color(0xFFE3F2FD),
              const Color(0xFFBBDEFB),
              const Color(0xFF90CAF9),
            ],
      ),
    );
  }

  Widget _buildLoginCard(
    BuildContext context, 
    AuthProvider authProvider, 
    ThemeProvider themeProvider,
    bool isTablet, 
    bool isPhone
  ) {
    final maxWidth = isTablet ? 400.0 : (isPhone ? double.infinity : 350.0);

    return Container(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Card(
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: EdgeInsets.all(isPhone ? 20 : 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(context, isPhone),
              SizedBox(height: isPhone ? 20 : 32),
              _buildThemeSwitch(themeProvider, isPhone),
              SizedBox(height: isPhone ? 20 : 24),
              _buildLoginForm(context, authProvider, isPhone),
              if (_errorMessage != null) ...[
                SizedBox(height: isPhone ? 12 : 16),
                _buildErrorMessage(context, isPhone),
              ],
              SizedBox(height: isPhone ? 20 : 24),
              _buildLoginButton(context, authProvider, isPhone),
              SizedBox(height: isPhone ? 16 : 20),
              _buildCredentialsHelp(context, authProvider, isPhone),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isPhone) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(isPhone ? 12 : 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.account_circle,
            size: isPhone ? 48 : 64,
            color: theme.colorScheme.primary,
          ),
        ),
        SizedBox(height: isPhone ? 12 : 16),
        Text(
          'Bienvenido',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: isPhone ? 24 : 28,
          ),
        ),
        SizedBox(height: isPhone ? 4 : 8),
        Text(
          'Inicia sesión para continuar',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            fontSize: isPhone ? 14 : 16,
          ),
        ),
      ],
    );
  }

  Widget _buildThemeSwitch(ThemeProvider themeProvider, bool isPhone) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.light_mode,
          size: isPhone ? 18 : 20,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        SizedBox(width: isPhone ? 8 : 12),
        CompactSwitch(
          value: themeProvider.isDarkMode,
          onChanged: (_) => themeProvider.toggleTheme(),
        ),
        SizedBox(width: isPhone ? 8 : 12),
        Icon(
          Icons.dark_mode,
          size: isPhone ? 18 : 20,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        ),
      ],
    );
  }

  Widget _buildLoginForm(BuildContext context, AuthProvider authProvider, bool isPhone) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            enabled: !authProvider.isLoading,
            decoration: InputDecoration(
              labelText: 'Correo electrónico',
              hintText: 'ejemplo@flutter.com',
              prefixIcon: const Icon(Icons.email_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor ingresa tu correo';
              }
              if (!value.contains('@')) {
                return 'Ingresa un correo válido';
              }
              return null;
            },
          ),
          SizedBox(height: isPhone ? 16 : 20),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            enabled: !authProvider.isLoading,
            onFieldSubmitted: (_) => _handleLogin(authProvider),
            decoration: InputDecoration(
              labelText: 'Contraseña',
              hintText: '••••••••',
              prefixIcon: const Icon(Icons.lock_outlined),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Por favor ingresa tu contraseña';
              }
              if (value.length < 6) {
                return 'La contraseña debe tener al menos 6 caracteres';
              }
              return null;
            },
          ),
          SizedBox(height: isPhone ? 12 : 16),
          Row(
            children: [
              Checkbox(
                value: _rememberMe,
                onChanged: authProvider.isLoading ? null : (value) {
                  setState(() {
                    _rememberMe = value ?? false;
                  });
                },
              ),
              Expanded(
                child: Text(
                  'Recordar sesión',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: isPhone ? 14 : 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage(BuildContext context, bool isPhone) {
    return Container(
      padding: EdgeInsets.all(isPhone ? 12 : 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: Theme.of(context).colorScheme.error,
            size: isPhone ? 20 : 24,
          ),
          SizedBox(width: isPhone ? 8 : 12),
          Expanded(
            child: Text(
              _errorMessage!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onErrorContainer,
                fontSize: isPhone ? 14 : 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context, AuthProvider authProvider, bool isPhone) {
    return SizedBox(
      height: isPhone ? 48 : 56,
      child: ElevatedButton(
        onPressed: authProvider.isLoading ? null : () => _handleLogin(authProvider),
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: authProvider.isLoading
          ? SizedBox(
              height: isPhone ? 20 : 24,
              width: isPhone ? 20 : 24,
              child: const CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              'Iniciar Sesión',
              style: TextStyle(
                fontSize: isPhone ? 16 : 18,
                fontWeight: FontWeight.w600,
              ),
            ),
      ),
    );
  }

  Widget _buildCredentialsHelp(BuildContext context, AuthProvider authProvider, bool isPhone) {
    final theme = Theme.of(context);
    
    return Container(
      padding: EdgeInsets.all(isPhone ? 12 : 16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: isPhone ? 16 : 18,
                color: theme.colorScheme.primary,
              ),
              SizedBox(width: isPhone ? 6 : 8),
              Text(
                'Credenciales de prueba:',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: isPhone ? 12 : 14,
                ),
              ),
            ],
          ),
          SizedBox(height: isPhone ? 8 : 10),
          ...authProvider.getValidEmails().map((email) {
            final password = authProvider.getPasswordForEmail(email)!;
            return Padding(
              padding: EdgeInsets.only(bottom: isPhone ? 4 : 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      email,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                        fontSize: isPhone ? 11 : 12,
                      ),
                    ),
                  ),
                  Text(
                    password,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      fontSize: isPhone ? 11 : 12,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  SizedBox(width: isPhone ? 4 : 6),
                  InkWell(
                    onTap: () => _fillCredentials(email, password),
                    child: Icon(
                      Icons.copy,
                      size: isPhone ? 14 : 16,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  void _fillCredentials(String email, String password) {
    setState(() {
      _emailController.text = email;
      _passwordController.text = password;
      _errorMessage = null;
    });
  }

  Future<void> _handleLogin(AuthProvider authProvider) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _errorMessage = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    final success = await authProvider.login(email, password);

    if (!success && mounted) {
      setState(() {
        _errorMessage = 'Credenciales incorrectas. Verifica tu email y contraseña.';
      });
    }
  }
}