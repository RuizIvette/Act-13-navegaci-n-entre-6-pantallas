import 'package:flutter/material.dart';
import 'mispantallas/InicioSesion.dart';
import 'mispantallas/Inicio.dart';
import 'mispantallas/didacticos.dart';
import 'mispantallas/marcas_destacadas.dart';
import 'mispantallas/edades.dart';
import 'mispantallas/perfil.dart';

void main() {
  runApp(const MiJugueteriaApp());
}

class MiJugueteriaApp extends StatelessWidget {
  const MiJugueteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Juguetería Ivette',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color(0xFFFDEEF4), // Rosa pálido de fondo
      ),
      // Definición de Rutas Nombradas
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioSesion(),
        '/inicio': (context) => const Inicio(),
        '/didacticos': (context) => const Didacticos(),
        '/marcas': (context) => const MarcasDestacadas(),
        '/edades': (context) => const Edades(),
        '/perfil': (context) => const Perfil(),
      },
    );
  }
}

// Widget auxiliar para el Drawer (se usa en varias pantallas)
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, left: 15, right: 15, bottom: 20),
            color: Colors.purple,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: Colors.purple)),
                    SizedBox(width: 10),
                    Text("Ivette", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
          ),
          ListTile(title: const Text("Inicio"), onTap: () => Navigator.pushNamed(context, '/inicio')),
          ListTile(title: const Text("Didácticos"), onTap: () => Navigator.pushNamed(context, '/didacticos')),
          ListTile(title: const Text("Marcas destacadas"), onTap: () => Navigator.pushNamed(context, '/marcas')),
          ListTile(title: const Text("Edades 3 a 5 años"), onTap: () => Navigator.pushNamed(context, '/edades')),
          ListTile(title: const Text("Perfil"), onTap: () => Navigator.pushNamed(context, '/perfil')),
        ],
      ),
    );
  }
}

// Barra de búsqueda reutilizable
Widget barraBusqueda() {
  return Padding(
    padding: const EdgeInsets.all(12),
    child: TextField(
      decoration: InputDecoration(
        hintText: "Buscar",
        suffixIcon: Container(
          color: Colors.purple,
          child: const Icon(Icons.search, color: Colors.white),
        ),
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
      ),
    ),
  );
}