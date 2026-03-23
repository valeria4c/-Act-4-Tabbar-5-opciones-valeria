import 'package:flutter/material.dart';

void main() {
  runApp(const StudioMochiApp());
}

class StudioMochiApp extends StatelessWidget {
  const StudioMochiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'STUDIO MOCHI 22PX',
      initialRoute: '/',
      routes: {
        '/': (context) => const MainTabScreen(),
      },
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF2C3E6B),
      ),
    );
  }
}

class MainTabScreen extends StatefulWidget {
  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0;

  // Lista de las 5 pantallas con sus respectivas imágenes de GitHub
  final List<Widget> _paginas = [
    _PaginaContenido(
      titulo: 'Inicio', 
      urlImagen: 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/eventos%20y%20personas.jpg'
    ),
    _PaginaContenido(
      titulo: 'Sesiones', 
      urlImagen: 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/GRADUACION.jpg'
    ),
    _PaginaContenido(
      titulo: 'Precios', 
      urlImagen: 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/FOTO2.jpg'
    ),
    _PaginaContenido(
      titulo: 'Galería', 
      urlImagen: 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/FOTO4.jpg'
    ),
    _PaginaContenido(
      titulo: 'Contacto', 
      urlImagen: 'https://raw.githubusercontent.com/valeria4c/imagenes/refs/heads/main/BODA1.jpg'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'STUDIO MOCHI 22PX',
          style: TextStyle(color: Color(0xFF2C3E6B), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: _paginas[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF2C3E6B), // Azul fondo
        selectedItemColor: const Color(0xFFF7A82D), // Naranja activo
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Sesiones'),
          BottomNavigationBarItem(icon: Icon(Icons.sell), label: 'Precio'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library), label: 'Galería'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Contacto'),
        ],
      ),
    );
  }
}

// Widget auxiliar para no repetir código en las pantallas
class _PaginaContenido extends StatelessWidget {
  final String titulo;
  final String urlImagen;

  const _PaginaContenido({required this.titulo, required this.urlImagen});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            titulo,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF2C3E6B)),
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              urlImagen,
              width: 250,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
            ),
          ),
        ],
      ),
    );
  }
}