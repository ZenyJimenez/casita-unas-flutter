import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Logo
              Image.asset(
                'assets/images/logo.png',
                height: 120,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.home, size: 80, color: AppTheme.primaryPink);
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Crea tu cuenta',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryPink,
                ),
              ),
              const Text(
                'Únete a nuestra comunidad de belleza',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textGrey,
                ),
              ),
              const SizedBox(height: 30),
              // Formulario
              const CustomTextField(
                label: 'Nombre Completo',
                hintText: 'Juanita Pérez',
                prefixIcon: Icons.person_outline,
              ),
              const CustomTextField(
                label: 'Teléfono',
                hintText: '555-123-4567',
                prefixIcon: Icons.phone_android_outlined,
              ),
              const CustomTextField(
                label: 'Correo Electrónico',
                hintText: 'tu@correo.com',
                prefixIcon: Icons.email_outlined,
              ),
              const CustomTextField(
                label: 'Contraseña',
                hintText: '********',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 20),
              // Botón Crear Cuenta
              ElevatedButton(
                onPressed: () {
                  // Lógica de registro más adelante
                },
                child: const Text('Crear Cuenta'),
              ),
              const SizedBox(height: 20),
              // Divisor
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('¿Ya tienes cuenta?', style: TextStyle(color: AppTheme.textGrey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 20),
              // Botón Inicia Sesión
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context); // Regresa al Login
                },
                child: const Text('Inicia Sesión'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
