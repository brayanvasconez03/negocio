import 'package:flutter/material.dart';

class ListaProductosPage extends StatelessWidget {
  const ListaProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final productos = [
      "Arroz",
      "Azúcar",
      "Aceite",
      "Fideos",
      "Leche",
      "Huevos",
      "Gaseosas",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: ListView.separated(
        itemCount: productos.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade50,
              child: const Icon(Icons.shopping_cart),
            ),
            title: Text(productos[index]),
            subtitle: const Text("Disponible en stock"),
            trailing: const Icon(Icons.arrow_forward_ios),
          );
        },
      ),
    );
  }
}
