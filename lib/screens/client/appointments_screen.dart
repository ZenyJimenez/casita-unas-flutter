import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/appointment_card.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mis Citas',
                style: TextStyle(
                  color: AppTheme.primaryPink,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Historial y próximas visitas',
                style: TextStyle(
                  color: AppTheme.textGrey,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              const AppointmentCard(
                serviceTitle: 'Uñas Acrílicas Escultural',
                status: 'Confirmada',
                date: '2026-04-20',
                time: '11:00',
                professional: 'Elena',
                price: '400',
                duration: '120 min',
                isRecurrent: true,
              ),
              const AppointmentCard(
                serviceTitle: 'Uñas Acrílicas Escultural',
                status: 'Confirmada',
                date: '2026-05-04',
                time: '11:00',
                professional: 'Elena',
                price: '400',
                duration: '120 min',
                isRecurrent: true,
              ),
              const AppointmentCard(
                serviceTitle: 'Uñas Acrílicas Escultural',
                status: 'Confirmada',
                date: '2026-05-18',
                time: '11:00',
                professional: 'Elena',
                price: '400',
                duration: '120 min',
                isRecurrent: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
