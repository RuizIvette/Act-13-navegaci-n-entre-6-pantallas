import 'package:flutter/material.dart';
import '../main.dart';

class Edades extends StatelessWidget {
  const Edades({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.purple, 
        iconTheme: const IconThemeData(color: Colors.white), 
        title: const Text("Juguetería Ivette", style: TextStyle(color: Colors.white))
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          barraBusqueda(),
          const Padding(
            padding: EdgeInsets.all(10), 
            child: Text("Edades 3 a 5 años", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10), 
            child: Text("(2) productos")
          ),
          
          // --- AQUÍ CAMBIAS LAS IMÁGENES PASANDO LA URL ---
          _tarjetaHorizontal(
            "Rompecabezas", 
            "https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/rompe.jfif"
          ),
          _tarjetaHorizontal(
            "Set de Playa", 
            "https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/playa.jfif"
          ),
        ],
      ),
    );
  }

  // Actualizamos el método para recibir el parámetro 'url'
  Widget _tarjetaHorizontal(String nombre, String url) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          // Usamos la variable 'url' que viene por parámetro
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.network(
              url, 
              width: 80, 
              height: 80, 
              fit: BoxFit.cover,
              // Por si la imagen falla al cargar, muestra un icono de error
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 80, color: Colors.grey),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))
          ),
          IconButton(
            onPressed: () {}, 
            icon: const Icon(Icons.shopping_cart, color: Colors.purple)
          )
        ],
      ),
    );
  }
}