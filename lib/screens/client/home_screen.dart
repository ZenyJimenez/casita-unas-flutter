import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/service_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header con saludo y avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hola,',
                        style: TextStyle(color: AppTheme.textGrey, fontSize: 16),
                      ),
                      Text(
                        'Clienta Prueba',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: AppTheme.primaryPink.withOpacity(0.1),
                    radius: 25,
                    child: const Text(
                      'C',
                      style: TextStyle(
                        color: AppTheme.primaryPink,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                '¿Qué te gustaría hacerte hoy?',
                style: TextStyle(
                  color: AppTheme.primaryPink,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              // Listado de servicios
              const ServiceCard(
                title: 'Uñas Acrílicas Escultural',
                description: 'Diseño escultural a la medida',
                price: '400',
                imageUrl: 'https://images.unsplash.com/photo-1604654894610-df63bc536371?q=80&w=300&h=300&auto=format&fit=crop',
              ),
              const ServiceCard(
                title: 'Rizado de pestañas',
                description: 'Rizado duradero y natural',
                price: '500',
                imageUrl: 'https://images.unsplash.com/photo-1583001931096-959e9a1a6223?q=80&w=300&h=300&auto=format&fit=crop',
              ),
              const ServiceCard(
                title: 'Pedicura Spa',
                description: 'Limpieza profunda y esmaltado',
                price: '500',
                imageUrl: 'https://images.unsplash.com/photo-1519415510236-85591199a60e?q=80&w=300&h=300&auto=format&fit=crop',
              ),
              const ServiceCard(
                title: 'Masaje Relajante',
                description: 'Masaje de cuerpo completo para liberar tensión',
                price: '600',
                imageUrl: 'https://images.unsplash.com/photo-1544161515-4ab6ce6db874?q=80&w=300&h=300&auto=format&fit=crop',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
