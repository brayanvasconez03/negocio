import 'package:flutter/material.dart';
import 'pantallas/lista_productos.dart';
import 'pantallas/categorias.dart';
import 'pantallas/login.dart';
import 'pantallas/registro_clientes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Negocio App",
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Negocio App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _menuCard(
              context,
              icono: Icons.shopping_bag,
              titulo: "Productos (ListView)",
              destino: const ListaProductosPage(),
            ),
            _menuCard(
              context,
              icono: Icons.category,
              titulo: "Categorías (Tabs)",
              destino: const CategoriasPage(),
            ),
            _menuCard(
              context,
              icono: Icons.login,
              titulo: "Inicio de Sesión",
              destino: const LoginPage(),
            ),
            _menuCard(
              context,
              icono: Icons.person_add,
              titulo: "Registro de Clientes",
              destino: const RegistroClientesPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required IconData icono,
    required String titulo,
    required Widget destino,
  }) {
    return Card(
      elevation: 4,
      shadowColor: Colors.blue.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ListTile(
        leading: Icon(icono, size: 35, color: Colors.blue),
        title: Text(titulo, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => destino));
        },
      ),
    );
  }
}
