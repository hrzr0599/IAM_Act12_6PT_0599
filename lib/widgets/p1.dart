import 'package:flutter/material.dart';

// --- NUEVA PÁGINA 1: MENÚ PRINCIPAL (PaginaDos) ---
class PaginaDos extends StatelessWidget {
  const PaginaDos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(height: 50, decoration: BoxDecoration(border: Border.all(color: Colors.black))),
          const Spacer(),
          const Icon(Icons.star, size: 80, color: Colors.blue),
          const Text('StarMedica', style: TextStyle(fontSize: 22, color: Colors.blueGrey)),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            onPressed: () => Navigator.pushNamed(context, '/login'),
            child: const Text('INICIAR SESIÓN', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pushNamed(context, '/registro'),
            child: const Text('REGISTRARSE', style: TextStyle(color: Colors.white)),
          ),
          const Spacer(),
          Container(height: 50, decoration: BoxDecoration(border: Border.all(color: Colors.black))),
        ],
      ),
    );
  }
}