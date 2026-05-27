import 'package:flutter/material.dart';
import 'comunidad.dart';
import 'package:flutter_application_1/widgets/gran_actividad.dart';

// --- ESTILOS DE TEXTO GLOBALES ---
const _titleStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  letterSpacing: 3.6,
);

const _sectionTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontWeight: FontWeight.w500,
  letterSpacing: 1.6,
  fontFamily: 'SF Pro Rounded',
);

const _cardTitleStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.bold,
  letterSpacing: 0.5,
);

// --- MODELO DE DATOS PARA SITIOS ---
class PlaceActivity {
  final String title;
  final String description;
  final String activityLevel;
  final String distance;
  final Color badgeColor;

  const PlaceActivity({
    required this.title,
    required this.description,
    required this.activityLevel,
    required this.distance,
    required this.badgeColor,
  });
}

// --- PANTALLA PRINCIPAL DE EXPLORACIÓN ---
class Exploracion extends StatelessWidget {
  const Exploracion({super.key});

  final List<PlaceActivity> activities = const [
    PlaceActivity(
      title: 'MANICOMIO ABANDONADO',
      description: 'Reporte de voces y sombras',
      activityLevel: 'ALTA',
      distance: '4.5 KM',
      badgeColor: Color(0xFFFF1414),
    ),
    PlaceActivity(
      title: 'TÚNEL DE LOS LAMENTOS',
      description: 'Interferencias estáticas y caídas bruscas de temperatura',
      activityLevel: 'ALTA',
      distance: '1.2 KM',
      badgeColor: Color(0xFFFF1414),
    ),
    PlaceActivity(
      title: 'CEMENTERIO CENTRAL (SECTOR 4)',
      description: 'Avistamiento de siluetas densas y anomalías magnéticas',
      activityLevel: 'MEDIA',
      distance: '6.8 KM',
      badgeColor: Color(0xFFFFCC00),
    ),
    PlaceActivity(
      title: 'HOSPITAL SAN JUAN CRISTO',
      description: 'Ecos de pasos en pisos sellados y luces parpadeantes',
      activityLevel: 'CRÍTICA',
      distance: '3.1 KM',
      badgeColor: Color(0xFF8B0000),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 90,
        automaticallyImplyLeading: false, 
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xB21C0102), Colors.black],
            ),
          ),
        ),
        title: const Center(
          child: Text(
            "LAST SIGNAL",
            style: _titleStyle,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Icon(Icons.location_on, color: Colors.white, size: 25),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Buscador(),
                  const SizedBox(height: 24),
                  
                  const Text('Cerca de ti', style: _sectionTitleStyle),
                  const SizedBox(height: 14),
                  
                  const TarjetasCercaDeTi(),
                  const SizedBox(height: 24),
                  
                  const Text('Gran actividad', style: _sectionTitleStyle),
                  const SizedBox(height: 14),

                  for (final item in activities) ...[
                    ActivityCard(data: item),
                    const SizedBox(height: 14),
                  ],
                  
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- BUSCADOR CON DEGRADADO ---
class Buscador extends StatelessWidget {
  const Buscador({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A0000), // Matiz carmesí sutil
            Color(0xFF1F1F1F),
          ],
        ),
        borderRadius: BorderRadius.circular(29),
        border: Border.all(color: Colors.red.withOpacity(0.15), width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.white54, size: 24),
          SizedBox(width: 12),
          Text(
            'Buscar lugar',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 16,
              fontFamily: 'SF Pro Rounded',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// --- CERCA DE TI ---
class TarjetasCercaDeTi extends StatelessWidget {
  const TarjetasCercaDeTi({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildMapCard(),
          const SizedBox(width: 14),
          _buildMapCard(),
        ],
      ),
    );
  }

  Widget _buildMapCard() {
    return Container(
      width: 290,
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.red.withOpacity(0.2), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Image.asset(
          "lib/img/mapa.png", 
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: const Color(0xFF111111),
              child: const Icon(Icons.map_outlined, color: Colors.white24, size: 40),
            );
          },
        ),
      ),
    );
  }
}

// --- TARJETA DE ACTIVIDAD CON DEGRADADO DE SEÑALES ---
class ActivityCard extends StatelessWidget {
  final PlaceActivity data;

  const ActivityCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const GranActividadScreen()),
        );
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF160000), // Rojo profundo oscuro de Señales
              Color(0xFF222222), // Gris carbón simétrico
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.red.withOpacity(0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title,
                style: _cardTitleStyle,
              ),
              const SizedBox(height: 6),
              Text(
                data.description,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 14,
                  fontFamily: 'SF Pro Rounded',
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Actividad ',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.4),
                          fontSize: 14,
                          fontFamily: 'SF Pro Rounded',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: data.badgeColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          data.activityLevel,
                          style: TextStyle(
                            color: data.badgeColor == const Color(0xFFFFCC00) ? Colors.black : Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    data.distance,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                      fontFamily: 'SF Pro Rounded',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}