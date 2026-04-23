import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class BookingScreen extends StatefulWidget {
  final String title;
  final String price;
  final String description;
  final String imageUrl;

  const BookingScreen({
    super.key,
    required this.title,
    required this.price,
    required this.description,
    required this.imageUrl,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  String selectedSpecialist = 'Elena';
  String selectedTime = '11:00';
  bool isRecurrent = false;

  final List<Map<String, dynamic>> specialists = [
    {'name': 'Katia', 'initial': 'K', 'color': Colors.pinkAccent},
    {'name': 'Elena', 'initial': 'E', 'color': Colors.purpleAccent},
    {'name': 'Vianey', 'initial': 'V', 'color': Colors.tealAccent},
  ];

  final List<String> timeSlots = [
    '09:00', '10:00', '11:00', '12:00',
    '13:00', '14:00', '15:00', '16:00',
    '17:00', '18:00'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image
            Stack(
              children: [
                Image.network(
                  widget.imageUrl,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(height: 300, color: AppTheme.lightGrey, child: const Icon(Icons.image));
                  },
                ),
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.4),
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          const Text('120 min', style: TextStyle(color: Colors.white)),
                          const SizedBox(width: 16),
                          const Icon(Icons.attach_money, color: Colors.white, size: 16),
                          Text(
                            '\$ Desde ${widget.price} MXN (El precio varia)',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.description,
                    style: const TextStyle(color: AppTheme.textGrey, fontSize: 16),
                  ),
                  const SizedBox(height: 32),
                  
                  // Especialista Section
                  const Row(
                    children: [
                      Icon(Icons.person_outline, color: AppTheme.primaryPink),
                      SizedBox(width: 8),
                      Text(
                        'Especialista',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: specialists.map((specialist) {
                      bool isSelected = selectedSpecialist == specialist['name'];
                      return GestureDetector(
                        onTap: () => setState(() => selectedSpecialist = specialist['name']),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected ? AppTheme.primaryPink : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 30,
                                backgroundColor: specialist['color'].withOpacity(0.3),
                                child: Text(
                                  specialist['initial'],
                                  style: TextStyle(
                                    color: specialist['color'],
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(specialist['name'], style: TextStyle(color: isSelected ? AppTheme.primaryPink : AppTheme.textGrey)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Fecha y Hora Section
                  const Row(
                    children: [
                      Icon(Icons.calendar_today_outlined, color: AppTheme.primaryPink),
                      SizedBox(width: 8),
                      Text(
                        'Fecha y Hora',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Date Picker Field (Simulado)
                  TextField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'dd / mm / aa',
                      suffixIcon: const Icon(Icons.calendar_month, color: AppTheme.primaryPink),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primaryPink),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.primaryPink),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Time Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: timeSlots.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedTime == timeSlots[index];
                      return GestureDetector(
                        onTap: () => setState(() => selectedTime = timeSlots[index]),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? AppTheme.primaryPink : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppTheme.lightGrey),
                          ),
                          child: Text(
                            timeSlots[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Toggle Recurrente
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.lightGrey.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppTheme.lightGrey),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.pink.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.repeat, color: AppTheme.primaryPink),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Citas recurrentes',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Agendar cada 2 semanas',
                                style: TextStyle(color: AppTheme.textGrey, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: isRecurrent,
                          activeColor: AppTheme.primaryPink,
                          onChanged: (value) => setState(() => isRecurrent = value),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Botón Confirmar
                  ElevatedButton(
                    onPressed: () {
                      // Confirmar cita
                    },
                    child: Text('Confirmar Cita - \$${widget.price}'),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
