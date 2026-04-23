import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_text_field.dart';
import 'register_screen.dart';
import 'main_screen.dart';
import '../admin/admin_main_screen.dart';
import '../employee/employee_main_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo
              Image.asset(
                'assets/images/logo.png',
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.home, size: 100, color: AppTheme.primaryPink);
                },
              ),
              const SizedBox(height: 20),
              const Text(
                'Inicia Sesión',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryPink,
                ),
              ),
              const Text(
                'Bienvenida de nuevo a tu comunidad de belleza',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textGrey,
                ),
              ),
              const SizedBox(height: 40),
              // Formulario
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
              // Botón Iniciar Sesión
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                  );
                },
                child: const Text('Inicia Sesión'),
              ),
              const SizedBox(height: 20),
              // Divisor
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text('¿Aún no tienes cuenta?', style: TextStyle(color: AppTheme.textGrey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 20),
              // Botón Crear Cuenta
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                  );
                },
                child: const Text('Crea tu cuenta'),
              ),
              const SizedBox(height: 30),
              // Botones de Simulación de Roles
              const Text('SIMULAR ENTRADA (PRUEBAS):', style: TextStyle(fontSize: 10, color: AppTheme.textGrey, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildRoleButton(context, 'Admin', AppTheme.primaryPink, const AdminMainScreen()),
                  const SizedBox(width: 10),
                  _buildRoleButton(context, 'Empleada', Colors.purple, const EmployeeMainScreen()),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(BuildContext context, String label, Color color, Widget screen) {
    return InkWell(
      onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => screen)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color),
        ),
        child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
      ),
    );
  }
}
