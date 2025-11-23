import 'package:flutter/material.dart';

class RegistroClientesPage extends StatefulWidget {
  const RegistroClientesPage({super.key});

  @override
  State<RegistroClientesPage> createState() => _RegistroClientesPageState();
}

class _RegistroClientesPageState extends State<RegistroClientesPage> {
  final _formKey = GlobalKey<FormState>();

  // Controladores opcionales (si luego quieres guardar en BD)
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final ciudadCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de Clientes"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Icon(Icons.person_add, size: 80, color: Colors.blue),

                  const SizedBox(height: 20),

                  // CÉDULA
                  TextFormField(
                    controller: cedulaCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Cédula",
                      prefixIcon: Icon(Icons.badge),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 10) {
                        return "Ingrese una cédula válida (10 dígitos)";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  // NOMBRE COMPLETO
                  TextFormField(
                    controller: nombreCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nombre completo",
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Ingrese el nombre completo";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  // DIRECCIÓN
                  TextFormField(
                    controller: direccionCtrl,
                    decoration: const InputDecoration(
                      labelText: "Dirección",
                      prefixIcon: Icon(Icons.home),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Ingrese la dirección";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  // TELÉFONO
                  TextFormField(
                    controller: telefonoCtrl,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: "Teléfono",
                      prefixIcon: Icon(Icons.phone),
                    ),
                    validator: (value) {
                      if (value == null || value.length < 10) {
                        return "Ingrese un teléfono válido";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  // CIUDAD
                  TextFormField(
                    controller: ciudadCtrl,
                    decoration: const InputDecoration(
                      labelText: "Ciudad",
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Ingrese la ciudad";
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 25),

                  // BOTÓN
                  FilledButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Cliente registrado exitosamente"),
                          ),
                        );
                      }
                    },
                    child: const Text("Registrar"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
