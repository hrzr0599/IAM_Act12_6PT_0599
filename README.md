# myapp

A new Flutter project.

<img width="436" height="756" alt="image" src="https://github.com/user-attachments/assets/017b4fe8-2f4b-48a2-8412-cb4613b5a01f" />

<img width="438" height="763" alt="image" src="https://github.com/user-attachments/assets/c5020983-d6e8-4357-8d75-24a8fd8b9342" />

<img width="441" height="757" alt="image" src="https://github.com/user-attachments/assets/240b56f6-14fd-46f3-93f4-5d7238665192" />

<img width="454" height="747" alt="image" src="https://github.com/user-attachments/assets/b3bb32f7-79b2-4129-a0c9-7d8772f7621c" />

<img width="443" height="759" alt="image" src="https://github.com/user-attachments/assets/85cee896-aeab-4a14-9db6-62442367d1ed" />

<img width="443" height="773" alt="image" src="https://github.com/user-attachments/assets/3270b756-f23b-43c7-a441-6e9c4d8df611" />

<img width="1228" height="832" alt="image" src="https://github.com/user-attachments/assets/d8a5b330-ef86-4498-9fa7-98d7dd03e1eb" />

<img width="1287" height="837" alt="image" src="https://github.com/user-attachments/assets/888a7671-e4b1-4e24-a960-bd794e6196c6" />

<img width="1211" height="816" alt="image" src="https://github.com/user-attachments/assets/e2ec8a52-ffe9-4fbe-a344-ef4ce54ad3d1" />

<img width="1295" height="831" alt="image" src="https://github.com/user-attachments/assets/2e94be9c-35b6-4353-9f24-f6c52d239db5" />

<img width="1207" height="813" alt="image" src="https://github.com/user-attachments/assets/5ecfe6af-b3ed-4710-b458-bc6eec68a1ab" />

<img width="1206" height="825" alt="image" src="https://github.com/user-attachments/assets/77d330bb-2854-4d5b-8fe7-fee439e8b889" />


<img width="1600" height="718" alt="image" src="https://github.com/user-attachments/assets/a85575c5-1337-4541-96bb-2056f343f440" />


Agrega a este codigo 3 pantallas mas:

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Médica',
      theme: ThemeData(
        primaryColor: const Color(0xFFD32F2F), // Rojo médico
        scaffoldBackgroundColor: Colors.white,
      ),
      // Rutas nombradas como solicitaste
      initialRoute: '/Inicio',
      routes: {
        '/Inicio': (context) => const PantallaInicio(),
        '/pantalla2': (context) => const PantallaAgendaEspecialidad(),
        '/pantalla3': (context) => const PantallaCalendario(),
      },
    );
  }
}

// --- PANTALLA 1: INICIO ---
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 220, 233, 255),
        title: const Text("Bienvenido, \nHernandez Roman", style: TextStyle(fontSize: 16)),
        actions: [
          const CircleAvatar(
            backgroundImage: NetworkImage('https://raw.githubusercontent.com/hrzr0599/imagenes-para-fluter-6-I-11-Feb-26/refs/heads/main/familyAHR.jpg'),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.notifications),
          const SizedBox(width: 10),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    _buildSquareButton(Icons.description, Colors.blue.shade100),
                    const SizedBox(height: 10),
                    const Text("Tus recetas", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
                Column(
                  children: [
                    _buildSquareButton(Icons.medication, Colors.red.shade100),
                    const SizedBox(height: 10),
                    const Text("Disponibilidad \nde medicamentos", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
              ],
            ),
            const Spacer(),
            _buildWideButton(Icons.watch, "Conecta \nReloj Inteligente", Colors.blue.shade50),
            const SizedBox(height: 15),
            _buildWideButton(Icons.medical_services, "Nuestro \nEquipo", Colors.red.shade50, isProfile: true),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 220, 233, 255),
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_add), label: ''),
        ],
        onTap: (index) {
          if (index == 1) Navigator.pushNamed(context, '/pantalla2');
        },
      ),
    );
  }

  Widget _buildSquareButton(IconData icon, Color color) {
    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.black12)),
      child: Icon(icon, size: 50, color: Colors.black87),
    );
  }

  Widget _buildWideButton(IconData icon, String text, Color color, {bool isProfile = false}) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.black12)),
      child: Row(
        children: [
          if (isProfile)
            const CircleAvatar(radius: 30, backgroundImage: NetworkImage('https://raw.githubusercontent.com/hrzr0599/imagenes-para-fluter-6-I-11-Feb-26/refs/heads/main/doctor1.jfif'))
          else
            Icon(icon, size: 40),
          const SizedBox(width: 20),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500))),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}

// --- PANTALLA 2: SELECCIÓN DE ESPECIALIDAD ---
class PantallaAgendaEspecialidad extends StatelessWidget {
  const PantallaAgendaEspecialidad({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.local_hospital, color: Colors.blue),
        title: const Text("Agenda Cita", style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSpecialtyTile(context, "Consulta General", Icons.family_restroom, Colors.blue.shade400),
          _buildSpecialtyTile(context, "Pediatría", Icons.child_care, Colors.red.shade400),
          _buildSpecialtyTile(context, "Endocrinología", Icons.medication_liquid, Colors.blue.shade400),
        ],
      ),
    );
  }

  Widget _buildSpecialtyTile(BuildContext context, String title, IconData icon, Color color) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/pantalla3'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Icon(icon, color: Colors.white, size: 30),
          ],
        ),
      ),
    );
  }
}

// --- PANTALLA 3: CALENDARIO ---
class PantallaCalendario extends StatefulWidget {
  const PantallaCalendario({super.key});

  @override
  State<PantallaCalendario> createState() => _PantallaCalendarioState();
}

class _PantallaCalendarioState extends State<PantallaCalendario> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 220, 220),
        title: const Text("Agenda Cita"),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          const Icon(Icons.calendar_today),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("Seleccione su fecha", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: 25, // Ejemplo de días
              itemBuilder: (context, index) {
                bool isSelected = _selectedDate?.day == (index + 1);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDate = DateTime(2023, 10, index + 1);
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red : Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "${index + 1}",
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


AGREGAR ESTAS 3 PANTALLAS (que serán mostradas antes de las que ya existen, usar los botones de OK en pantalla 2 y 3 para ir a la anterior pantalla 1-inicio):

import 'package:flutter/material.dart';
// --- PÁGINA 1: MENÚ PRINCIPAL ---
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


import 'package:flutter/material.dart';
// --- PÁGINA 2: INICIAR SESIÓN (NSS y Contraseña) ---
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
                  offset: const Offset(0, 3), // changes position of shadow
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
                  onPressed: () {}, // No funcional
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


// Widget auxiliar para crear las casillas con colores personalizados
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

import 'package:flutter/material.dart';
// --- PÁGINA 3: REGISTRO (Con imagen redonda) ---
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
                  offset: const Offset(0, 3), // changes position of shadow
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
                  onPressed: () {}, // No funcional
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


// Widget auxiliar para crear las casillas con colores personalizados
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

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
