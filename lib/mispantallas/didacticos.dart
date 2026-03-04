import 'package:flutter/material.dart';
import '../main.dart';

class Didacticos extends StatelessWidget {
  const Didacticos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      appBar: AppBar(backgroundColor: Colors.purple, iconTheme: const IconThemeData(color: Colors.white), title: const Text("Juguetería Ivette", style: TextStyle(color: Colors.white))),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            barraBusqueda(),
            Image.network('https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/iniciodes.jfif', height: 180, width: double.infinity, fit: BoxFit.cover),
            const Padding(padding: EdgeInsets.all(10), child: Text("didácticos", style: TextStyle(fontSize: 12))),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("Didácticos", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
            const Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("(1) productos")),
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              color: Colors.white,
              child: Row(
                children: [
                  Image.network('https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/didac.jfif', width: 80),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Abaco de madera", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("\$320.00"),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, padding: EdgeInsets.zero),
                    onPressed: () {},
                    child: const Icon(Icons.shopping_cart, color: Colors.white),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}