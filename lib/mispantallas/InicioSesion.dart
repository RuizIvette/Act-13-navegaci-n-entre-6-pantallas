import 'package:flutter/material.dart';

class InicioSesion extends StatelessWidget {
  const InicioSesion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Ivette Ruiz 6I", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.purple)),
            const SizedBox(height: 20),
            Container(
              width: 300,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Image.network('https://raw.githubusercontent.com/RuizIvette/imagenes/refs/heads/main/iniciosesion.png', height: 80),
                  const SizedBox(height: 15),
                  const Text("Iniciar Sesion", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  const TextField(decoration: InputDecoration(labelText: "Correo electrónico", border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  const TextField(obscureText: true, decoration: InputDecoration(labelText: "Contraseña", border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                      onPressed: () => Navigator.pushNamed(context, '/inicio'),
                      child: const Text("Confirmar", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(onPressed: () {}, child: const Text("registrarse", style: TextStyle(color: Colors.grey))),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}