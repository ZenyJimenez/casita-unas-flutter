import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppointmentCard extends StatelessWidget {
  final String serviceTitle;
  final String status;
  final String date;
  final String time;
  final String professional;
  final String price;
  final String duration;
  final bool isRecurrent;

  const AppointmentCard({
    super.key,
    required this.serviceTitle,
    required this.status,
    required this.date,
    required this.time,
    required this.professional,
    required this.price,
    required this.duration,
    this.isRecurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.lightGrey, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Título y Tag Recurrente
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  serviceTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (isRecurrent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'RECURRENTE',
                    style: TextStyle(
                      color: Colors.purple,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          // Precio y Duración
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$$price',
                    style: const TextStyle(
                      color: AppTheme.primaryPink,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    duration,
                    style: const TextStyle(
                      color: AppTheme.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Fecha y Hora
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.lightGrey.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 18, color: AppTheme.textGrey),
                const SizedBox(width: 8),
                Text(date, style: const TextStyle(color: Colors.black87)),
                const SizedBox(width: 16),
                const Icon(Icons.access_time, size: 18, color: AppTheme.textGrey),
                const SizedBox(width: 8),
                Text(time, style: const TextStyle(color: Colors.black87)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Profesional y Botón Eliminar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppTheme.lightGrey,
                    child: Text(
                      professional[0],
                      style: const TextStyle(fontSize: 12, color: AppTheme.textGrey),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    professional,
                    style: const TextStyle(color: AppTheme.textGrey, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const Icon(Icons.delete_outline, color: Colors.redAccent, size: 22),
            ],
          ),
        ],
      ),
    );
  }
}
