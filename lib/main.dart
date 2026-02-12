import 'package:flutter/material.dart';

void main() => runApp(const Appmascotas());

class Appmascotas extends StatelessWidget {
  const Appmascotas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mascotas',
      home: const AccesoriosMascotas(),
    );
  }
} // fin clase Appmascotas

class AccesoriosMascotas extends StatelessWidget {
  const AccesoriosMascotas({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Definimos los datos fuera del return para que el código sea legible
    final List<Map<String, dynamic>> items = [
      {
        'titulo': 'Camas Pro',
        'sub': 'Descanso premium para tu mascota',
        'icon': Icons.bed_rounded,
        'color': Colors.blueAccent
      },
      {
        'titulo': 'Alimentación',
        'sub': 'Croquetas y premios orgánicos',
        'icon': Icons.set_meal_rounded,
        'color': Colors.orangeAccent
      },
      {
        'titulo': 'Juguetes',
        'sub': 'Diversión infinita asegurada',
        'icon': Icons.toys_rounded,
        'color': Colors.purpleAccent
      },
      {
        'titulo': 'Higiene',
        'sub': 'Shampoo y cepillos suaves',
        'icon': Icons.clean_hands_rounded,
        'color': Colors.tealAccent.shade700
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "chofy's pets 6j",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD2B48C),
        leading: IconButton(
          icon: const Icon(Icons.camera_alt, color: Colors.black),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.pets, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.medical_services, color: Color(0xFFEB96B2)),
            onPressed: () {},
          ),
        ],
      ),
      // 2. Integramos el body funcional
      body: ListView.builder(
        padding: const EdgeInsets.all(20.0),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: item['color'].withOpacity(0.1),
                child: Icon(item['icon'], color: item['color']),
              ),
              title: Text(
                item['titulo'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: Colors.black87
                ),
              ),
              subtitle: Text(item['sub']),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () {
                // Acción funcional: muestra un mensaje al tocar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Explorando categoría: ${item['titulo']}'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
} // fin clase AccesoriosMascotas