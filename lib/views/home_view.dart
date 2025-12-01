import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../theme/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final pets = [
      {
        'name': 'Rocky',
        'location': 'ocoyork - Colonia los pinos',
        'image': 'assets/images/dog1.jpg',
      },
      {
        'name': 'Mia',
        'location': 'ocoyork - belen',
        'image': 'assets/images/cat1.jpg',
      },
      {
        'name': 'Toby',
        'location': 'ocyork - guadalupe',
        'image': 'assets/images/dog2.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Patitas Perdidas',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.cream, AppColors.background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                const Icon(Icons.pets, color: AppColors.accent, size: 26),
                const SizedBox(width: 8),
                Text(
                  'Mascotas Perdidas Cerca de Ti',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent.withOpacity(0.9),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            // Lista de tarjetas de mascotas
            ...pets.map(
              (pet) => Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Hero(
                  tag: pet['name']!,
                  child: CustomCard(
                    name: pet['name']!,
                    location: pet['location']!,
                    imagePath: pet['image']!,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            // Contenedor de consejos
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.light,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.lightbulb_outline,
                    color: AppColors.primary,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Consejo:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: AppColors.accent,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Mantén una foto reciente de tu mascota y asegúrate de que use una placa con tu número de contacto. Esto puede marcar la diferencia.',
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.4,
                            color: AppColors.darkBrown,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
