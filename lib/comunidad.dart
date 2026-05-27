import 'package:flutter/material.dart';

// --- ESTILOS DE TEXTO GLOBALES (Mismo estilo SF Pro Rounded de Señales) ---
const _titleStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.7,
  letterSpacing: 3.6,
);

const _topRightButtonStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 2.13,
  letterSpacing: 1.28,
);

const _usernameStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  letterSpacing: 0.5,
);

const _handleStyle = TextStyle(
  color: Color.fromRGBO(255, 255, 255, 0.54),
  fontSize: 16,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
);

const _bodyTextStyle = TextStyle(
  color: Color.fromRGBO(255, 255, 255, 0.7),
  fontSize: 16,
  fontFamily: 'SF Pro Rounded',
  height: 1.3,
);

// --- MODELO DE DATOS COMPACTO (Soporta toda tu información) ---
class PostData {
  final String name;
  final String handle;
  final String avatarUrl;
  final String content;
  final String? imageUrl;

  const PostData({
    required this.name,
    required this.handle,
    required this.avatarUrl,
    required this.content,
    this.imageUrl,
  });
}

// --- VISTA DE COMUNIDAD COMPLETA ---
class ComunidadView extends StatelessWidget {
  const ComunidadView({super.key});

  // AQUÍ ESTÁ TODA TU INFORMACIÓN ORIGINAL RECUPERADA AL 100%
  final List<PostData> posts = const [
    // Component18
    PostData(
      name: "Santiago Pérez",
      handle: "@SantiP",
      avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNqpDLR_hQ1bxxhYi9UaXbmkz5oxkGl6Hunw&s",
      content: "Se reportan interferencias en la señal de radio en zonas rurales durante la madrugada...\n#Señal #Interferencia",
      imageUrl: "https://es.handheld-twowayradio.com/uploads/15814/info/202507091830154ac01.jpg?size=x0",
    ),
    // Component19
    PostData(
      name: "Mariana López",
      handle: "@MaraL",
      avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5KMAhAtSHcovMVv4uyJKJT3hf-p9Lrijh7w&s",
      content: "Hoy se reportó una actividad extraña cerca del bosque. Se escucharon sonidos y se vieron luces moviéndose entre los árboles.",
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6A6R_9tSg3_gN8W08Z0h5w68_y5L6unw89g&s",
    ),
    // Component20
    PostData(
      name: "Lyc",
      handle: "@CRamirez",
      avatarUrl: "https://media.istockphoto.com/id/1183751470/es/foto/segador-grim-que-llega-hacia-la-c%C3%A1mara.jpg?s=612x612&w=0&k=20&c=lD7DgySj6t9InQIf7norq1_OooQcRWJZz6-I6YHc7Gw=",
      content: "ADVERTENCIA: La policia está patrullando la zona del tunel...",
      imageUrl: "https://img.FREePIK.com/fotos-premium/gato-negro-ojos-azules-que-esta-sentado-oscuridad_1055523-28989.jpg?w=360",
    ),
    // Component6
    PostData(
      name: "Santiago Pérez",
      handle: "@SantiP",
      avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNqpDLR_hQ1bxxhYi9UaXbmkz5oxkGl6Hunw&s",
      content: "Se reportan interferencias en la señal de radio en zonas rurales durante la madrugada...\n#Señal #Interferencia",
    ),
    // Component7
    PostData(
      name: "Mariana López",
      handle: "@MaraL",
      avatarUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5KMAhAtSHcovMVv4uyJKJT3hf-p9Lrijh7w&s",
      content: "Hoy se reportó una actividad extraña cerca del bosque. Se escucharon sonidos y se vieron luces moviéndose entre los árboles.",
    ),
    // Component8
    PostData(
      name: "Andrés Martínez",
      handle: "@AndresM",
      avatarUrl: "https://cdn.prod.website-files.com/5bb935bc82df35adf0b4278a/5d7f775e51823d98e4ec9edb_La-cultura-de-la-Muerte-1.jpg",
      content: "Se detectaron fuertes vientos y caída de ramas en varios sectores del barrio durante la tarde.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360), // Estructura idéntica a SenalesApp
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  
                  // --- PARTE SUPERIOR (Idéntica a la estructura de Señales) ---
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        child: Text(
                          'COMUNIDAD',
                          style: _titleStyle,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      // Botón superior derecho estilizado igual al de "En Vivo"
                      Container(
                        height: 38,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF2A0000),
                              Color(0xFF8B0000),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.public,
                              color: Color(0xFFB00000),
                              size: 20,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Feed',
                              style: _topRightButtonStyle,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 40),

                  // --- LISTA DE PUBLICACIONES ---
                  for (final post in posts) ...[
                    CommunityPostCard(data: post),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- CARD DE PUBLICACIÓN UNIFICADA ---
class CommunityPostCard extends StatelessWidget {
  final PostData data;

  const CommunityPostCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF160000), // Rojo profundo
            Color(0xFF222222), // Gris oscuro
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.red.withOpacity(0.15),
        ),
      ),
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // FOTO PERFIL
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(data.avatarUrl),
              ),
              const SizedBox(width: 12),
              
              // TEXTOS (Nombre, Usuario y Contenido)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(data.name, style: _usernameStyle),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            data.handle,
                            style: _handleStyle,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(data.content, style: _bodyTextStyle),
                  ],
                ),
              ),
            ],
          ),
          
          // Muestra la imagen original de tus componentes SOLO si el post la tiene asignada
          if (data.imageUrl != null) ...[
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  data.imageUrl!,
                  width: 250,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
          
          const SizedBox(height: 14),
          
          // BOTONES DE ACCIÓN ACCESIBLES
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () {},
                    icon: const Icon(Icons.favorite_border, color: Colors.white70, size: 22),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () {},
                    icon: const Icon(Icons.forum_outlined, color: Colors.white70, size: 22),
                  ),
                ],
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () {},
                icon: const Icon(Icons.send_outlined, color: Colors.white70, size: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }
}