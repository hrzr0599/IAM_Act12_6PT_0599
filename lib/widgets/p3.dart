import 'package:flutter/material.dart';

// --- NUEVA PÁGINA 3: REGISTRO (PaginaCuatro) ---
class PaginaCuatro extends StatelessWidget {
  const PaginaCuatro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('REGISTRARSE', style: TextStyle(color: Colors.lightBlueAccent)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.lightBlueAccent),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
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
                Row(
                  children: [
                    Column(
                      children: [
                        const CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/3135/3135715.png'),
                        ),
                        const Text("foto", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(width: 20),
                    Expanded(child: _crearCasilla("Hernandez Roman A", Colors.red)),
                  ],
                ),
                const SizedBox(height: 20),
                _crearCasilla("Correo", Colors.red),
                const SizedBox(height: 10),
                _crearCasilla("NSS", Colors.red),
                const SizedBox(height: 10),
                _crearCasilla("Contraseña", Colors.red),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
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