import 'package:flutter/material.dart';
import 'usuariopf.dart';
import 'señales.dart';
import 'comunidad.dart';
import 'exploracion.dart';


void main() {
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;

  final List<Widget> _paginas = const [
    Exploracion(),
    ComunidadView(),
    SenalesApp(),
    Usuariopf(),
    Placeholder(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        body: _paginas[_paginaActual],

        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,

    colors: [
      Color(0xFF1A0000), // vino muy oscuro
      Color(0xFF3B0000), // vino tinto
      Color(0xFF5C0000), // rojo vino
      Color(0xFF8B0000), // rojo intenso
      Color(0xFFB00000), // rojo brillante
    ],

    stops: [0.0,0.25,0.5,0.75,1.0,],
  ),
),

          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,

            currentIndex: _paginaActual,

            selectedItemColor: const Color.fromARGB(255, 27, 23, 23),
            unselectedItemColor: const Color.fromARGB(95, 255, 255, 255),

            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),

            unselectedLabelStyle: const TextStyle(
              fontSize: 11,
            ),

            onTap: (index) {
              setState(() {
                _paginaActual = index;
              });
            },

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.explore_outlined),
                activeIcon: Icon(Icons.explore),
                label: 'Exploración',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.groups_outlined),
                activeIcon: Icon(Icons.groups),
                label: 'Comunidad',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.location_on_outlined),
                activeIcon: Icon(Icons.location_on),
                label: 'Señales',
              ),

              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}


