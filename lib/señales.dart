import 'package:flutter/material.dart';
import 'envivos.dart';
import 'desafio.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SenalesApp(),
    ),
  );
}

const _titleStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.7,
  letterSpacing: 3.6,
);

const _liveBadgeStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 2.13,
  letterSpacing: 1.28,
);

const _explorationButtonStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 1.7,
  letterSpacing: 0.8,
);

const _sectionStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.7,
  letterSpacing: 1.6,
);

const _explorationNameStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 1.06,
  letterSpacing: 0.54,
);

const _explorationDistanceStyle = TextStyle(
  color: Color.fromRGBO(255, 255, 255, 0.59),
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.06,
  letterSpacing: 0.54,
);

const _challengeDescriptionStyle = TextStyle(
  color: Color.fromRGBO(255, 255, 255, 0.59),
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.06,
  letterSpacing: 0.54,
);

const _challengeButtonStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 1.06,
  letterSpacing: 0.54,
);

class SenalesText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final double? width;
  final double? height;
  final TextAlign textAlign;

  const SenalesText(
    this.text, {
    super.key,
    required this.style,
    this.width,
    this.height,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    final child = Text(
      text,
      style: style,
      textAlign: textAlign,
    );

    if (width == null && height == null) {
      return child;
    }

    return SizedBox(
      width: width,
      height: height,
      child: child,
    );
  }
}

class ExplorationCard extends StatelessWidget {
  final String title;
  final String distance;
  final String? imageUrl;

  const ExplorationCard({
    super.key,
    required this.title,
    required this.distance,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 372,
      height: 72,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1A0000),
            Color(0xFF3B0000),
            Color(0xFF8B0000),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.red.withOpacity(0.2),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 14.8,
        vertical: 4.2,
      ),
      child: Row(
        children: [
          if (imageUrl != null)
            CircleAvatar(
              radius: 31,
              backgroundImage: NetworkImage(imageUrl!),
            )
          else
            CircleAvatar(
              radius: 31,
              backgroundColor: Colors.grey[700],
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SenalesText(
                    title,
                    style: _explorationNameStyle,
                  ),
                ),
                SenalesText(
                  distance,
                  style: _explorationDistanceStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChallengeCard extends StatelessWidget {
  final String description;

  const ChallengeCard({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 372,
      height: 133,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF160000),
            Color(0xFF3B0000),
            Color(0xFF8B0000),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.red.withOpacity(0.2),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        21,
        17,
        18,
        12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SenalesText(
            description,
            style: _challengeDescriptionStyle,
          ),
          const Spacer(),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DesafioApp(),
                  ),
                );
              },
              child: Container(
                height: 37,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF5C0000),
                      Color(0xFFB00000),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cloud_upload,
                      color: Colors.white,
                      size: 24,
                    ),
                    SizedBox(width: 12),
                    SenalesText(
                      'Subir evidencia',
                      style: _challengeButtonStyle,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SenalesApp extends StatelessWidget {
  const SenalesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 20,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 360,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),

                      const SizedBox(width: 49),

                      const Expanded(
                        child: SenalesText(
                          'SEÑALES',
                          style: _titleStyle,
                          textAlign: TextAlign.center,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EnvivosApp(),
                            ),
                          );
                        },
                        child: Container(
                          width: 150,
                          height: 43,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF2A0000),
                                Color(0xFF8B0000),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.cast_connected,
                                color: Color(0xFFB00000),
                                size: 24,
                              ),
                              SizedBox(width: 6),
                              SenalesText(
                                'En Vivo',
                                style: _liveBadgeStyle,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  Container(
                    height: 50,
                    width: 270,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1A0000),
                          Color(0xFF8B0000),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.red,
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.explore,
                          color: Colors.white70,
                          size: 25,
                        ),
                        SizedBox(width: 4),
                        Expanded(
                          child: SenalesText(
                            'Iniciar Exploración',
                            style: _explorationButtonStyle,
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: 378,
                    height: 252,
                    decoration: ShapeDecoration(
                      image: const DecorationImage(
                        image: AssetImage(
                          'lib/img/mapa.jpg',
                        ),
                        fit: BoxFit.fill,
                      ),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          width: 3,
                          color: Color(0xFFB00000),
                        ),
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const SenalesText(
                    'Últimas exploraciones',
                    style: _sectionStyle,
                  ),

                  const SizedBox(height: 12),

                  ExplorationCard(
                    title: 'Cementerio Central',
                    distance: '0.5 km',
                    imageUrl:
                        'https://i.pinimg.com/736x/ce/35/3f/ce353fa1935f2247b20376becec7aaa8.jpg',
                  ),

                  const SizedBox(height: 12),

                  ExplorationCard(
                    title: 'Secretos entre ruinas',
                    distance: '1.2 km',
                    imageUrl:
                        'https://tubarco.news/wp-content/uploads/2025/03/Captura-de-pantalla-2025-03-15-145643.png',
                  ),

                  const SizedBox(height: 20),

                  const SenalesText(
                    'Desafíos',
                    style: _sectionStyle,
                  ),

                  const SizedBox(height: 12),

                  const ChallengeCard(
                    description:
                        'Investigar fenómenos paranormales en lugares históricos y documentar tus hallazgos para la comunidad',
                  ),

                  const SizedBox(height: 12),

                  const ChallengeCard(
                    description:
                        'Capturar apariciones espectrales y compartir tus experiencias más aterradoras con otros investigadores',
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