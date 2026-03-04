import 'package:flutter/material.dart';

// --- NUEVA PÁGINA 2: INICIAR SESIÓN (PaginaTres) ---
class PaginaTres extends StatelessWidget {
  const PaginaTres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INICIAR SESION', style: TextStyle(color: Colors.lightBlueAccent)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.lightBlueAccent),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 50, color: Colors.blue),
                const Text('StarMedica'),
                const SizedBox(height: 30),
                _crearCasilla("NSS", Colors.blue),
                const SizedBox(height: 15),
                _crearCasilla("Contraseña", Colors.blue),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  // Redirige a la Pantalla de Inicio original
                  onPressed: () => Navigator.pushNamed(context, '/Inicio'),
                  child: const Text('OK', style: TextStyle(color: Colors.white)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget auxiliar compartido para cajas de texto
Widget _crearCasilla(String texto, Color color) {
  return TextField(
    decoration: InputDecoration(
      filled: true,
      fillColor: color,
      hintText: texto,
      hintStyle: const TextStyle(color: Colors.white),
      border: const OutlineInputBorder(borderSide: BorderSide.none),
    ),
  );
}