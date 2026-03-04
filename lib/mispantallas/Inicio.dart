import 'package:flutter/material.dart';
import '../main.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Juguetería Ivette", style: TextStyle(color: Colors.white)),
        actions: const [
          Icon(Icons.favorite_border), SizedBox(width: 10),
          Icon(Icons.shopping_cart_outlined), SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.pink[200],
            padding: const EdgeInsets.all(5),
            child: const Center(child: Text("Envio gratis", style: TextStyle(fontWeight: FontWeight.bold))),
          ),
          barraBusqueda(),
          Image.network('https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/iniciodes.jfif', height: 180, width: double.infinity, fit: BoxFit.cover),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.purple[50], borderRadius: BorderRadius.circular(10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Lo más vendido", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _productoMini("Barbie", "https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/barbie.jfif", "\$450"),
                      const SizedBox(width: 10),
                      _productoMini("Osito", "https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/osito.jfif", "\$250"),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _productoMini(String nombre, String url, String precio) {
    return Expanded(
      child: Container(
        color: Colors.pink[50],
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Image.network(url, height: 80),
            Text(nombre),
            Text(precio, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}