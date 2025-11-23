import 'package:flutter/material.dart';

class CategoriasPage extends StatelessWidget {
  const CategoriasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Categorías"),
          bottom: const TabBar(
            indicatorColor: Colors.blue,
            tabs: [
              Tab(icon: Icon(Icons.local_drink), text: "Bebidas"),
              Tab(icon: Icon(Icons.fastfood), text: "Snacks"),
              Tab(icon: Icon(Icons.icecream), text: "Lácteos"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _CategoriaCard(titulo: "Bebidas"),
            _CategoriaCard(titulo: "Snacks"),
            _CategoriaCard(titulo: "Lácteos"),
          ],
        ),
      ),
    );
  }
}

class _CategoriaCard extends StatelessWidget {
  final String titulo;

  const _CategoriaCard({required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        elevation: 6,
        shadowColor: Colors.blue.withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Text(
            titulo,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
