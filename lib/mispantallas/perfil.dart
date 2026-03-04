import 'package:flutter/material.dart';
import '../main.dart';

class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Juguetería", style: TextStyle(color: Colors.white)),
        actions: const [
          Icon(Icons.favorite_border), SizedBox(width: 10),
          Icon(Icons.shopping_cart_outlined), SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Perfil", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400)),
            const SizedBox(height: 15),
            // Tarjeta de Usuario
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.purple[50], borderRadius: BorderRadius.circular(10)),
              child: Row(
                children: [
                  const CircleAvatar(radius: 25, backgroundColor: Colors.grey, child: Icon(Icons.person, color: Colors.white)),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Ivette Ruiz 6I", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("Usuario", style: TextStyle(color: Colors.black54)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Pedidos Recientes
            const Text("Pedidos recientes", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(border: Border.all(color: Colors.black26)),
              child: const Center(child: Text("No se encontraron resultados", style: TextStyle(fontStyle: FontStyle.italic))),
            ),
            const SizedBox(height: 25),
            // Reseñas
            const Text("Reseñas", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(border: Border.all(color: Colors.black26)),
              child: const Center(child: Text("Sin reseñas")),
            ),
          ],
        ),
      ),
    );
  }
}