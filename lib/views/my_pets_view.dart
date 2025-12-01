import 'package:flutter/material.dart';
import '../widgets/custom_card.dart';
import '../theme/app_colors.dart';

class MyPetsView extends StatelessWidget {
  const MyPetsView({super.key});

  @override
  Widget build(BuildContext context) {
    final pets = [
      {'name': 'Max', 'location': 'En casa', 'image': 'assets/images/dog1.jpg'},
      {
        'name': 'Luna',
        'location': 'en el patio',
        'image': 'assets/images/cat1.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Mis Mascotas',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        elevation: 4,
      ),
      body: Column(
        children: [
          // Encabezado
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Column(
              children: const [
                Icon(Icons.pets_rounded, color: Colors.white, size: 40),
                SizedBox(height: 8),
                Text(
                  'Aquí están tus amiguitos, tu familia',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Lista de mascotas
          Expanded(
            child: pets.isEmpty
                ? const Center(
                    child: Text(
                      'Aún no has registrado mascotas',
                      style: TextStyle(fontSize: 16, color: AppColors.accent),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    itemCount: pets.length,
                    itemBuilder: (context, index) {
                      final pet = pets[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CustomCard(
                          name: pet['name']!,
                          location: pet['location']!,
                          imagePath: pet['image']!,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // Botón flotante para aniadir
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/addpet'),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          'Agregar Mascota',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
