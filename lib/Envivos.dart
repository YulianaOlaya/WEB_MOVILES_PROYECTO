import 'package:flutter/material.dart';

const _titleStyle = TextStyle(
  color: Colors.white,
  fontSize: 22,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.55,
  letterSpacing: 3.96,
);

const _searchPlaceholderStyle = TextStyle(
  color: Colors.white,
  fontSize: 20,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.90,
  letterSpacing: 0.60,
);

const _cardNameStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 1.06,
  letterSpacing: 0.54,
);

const _cardHandleStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.06,
  letterSpacing: 0.54,
);

const _cardDescriptionStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w500,
  height: 1.06,
  letterSpacing: 0.54,
);

const _cardBadgeStyle = TextStyle(
  color: Color(0xFFB40000),
  fontSize: 15,
  fontFamily: 'SF Pro Rounded',
  fontWeight: FontWeight.w700,
  height: 2.67,
  letterSpacing: 0.60,
);

class LiveEventCard extends StatelessWidget {
  const LiveEventCard({
    super.key,
    required this.imageUrl,
    required this.initials,
    required this.handle,
    required this.description,
    required this.location,
    required this.badgeText,
  });

  final String imageUrl;
  final String initials;
  final String handle;
  final String description;
  final String location;
  final String badgeText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 205,

      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    width: 2,
                    color: Color(0xFFFF0000),
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
              ),

              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      decoration: ShapeDecoration(
                        color: const Color(0xCC222222),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 15,
                    top: 13,

                    child: SizedBox(
                      width: 346,
                      height: 215.77,

                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          Container(
                            width: 62,
                            height: 62,

                            decoration: ShapeDecoration(
                              image: DecorationImage(
                                image: NetworkImage(imageUrl),
                                fit: BoxFit.cover,
                              ),
                              shape: const OvalBorder(),
                            ),
                          ),

                          const SizedBox(width: 12),

                          SizedBox(
                            width: 272,
                            height: 134,

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [
                                Container(
                                  width: double.infinity,

                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 1,
                                    vertical: 2,
                                  ),

                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      SizedBox(
                                        width: 209,

                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 30,
                                              height: 30,

                                              child: Text(
                                                initials,
                                                textAlign:
                                                    TextAlign.center,
                                                style:
                                                    _cardNameStyle,
                                              ),
                                            ),

                                            const SizedBox(width: 8),

                                            SizedBox(
                                              width: 131,
                                              height: 30,

                                              child: Text(
                                                handle,
                                                textAlign:
                                                    TextAlign.center,

                                                style:
                                                    _cardHandleStyle
                                                        .copyWith(
                                                  color: Colors.white
                                                      .withOpacity(
                                                    0.59,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      SizedBox(
                                        width: 262,
                                        height: 69,

                                        child: Text(
                                          description,

                                          style:
                                              _cardDescriptionStyle
                                                  .copyWith(
                                            color: Colors.white
                                                .withOpacity(0.82),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 90,
            top: 115,

            child: SizedBox(
              width: 262,
              height: 80.10,

              child: Text(
                location,

                maxLines: 1,
                overflow: TextOverflow.ellipsis,

                style: _cardHandleStyle.copyWith(
                  fontSize: 15,
                  color: Colors.white.withOpacity(0.59),
                ),
              ),
            ),
          ),

          Positioned(
            left: 85,
            top: 150,

            child: Container(
              width: 240,
              height: 39.47,

              alignment: Alignment.center,

              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    width: 1,
                    color: Color(0xFFB40000),
                  ),

                  borderRadius: BorderRadius.circular(21),
                ),
              ),

              child: Text(
                badgeText,
                textAlign: TextAlign.center,
                style: _cardBadgeStyle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EnvivosApp extends StatelessWidget {
  const EnvivosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      scrollBehavior:
          const MaterialScrollBehavior().copyWith(
        overscroll: false,
      ),

      theme: ThemeData.dark(),

      home: Scaffold(
        backgroundColor: Colors.black,

        body: SafeArea(
          child: SingleChildScrollView(
            physics:
                const ClampingScrollPhysics(),

            padding:
                const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 20,
            ),

            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(
                  maxWidth: 360,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 34,

                      child: Stack(
                        alignment: Alignment.center,

                        children: [
                          Positioned(
                            left: 0,

                            child: GestureDetector(
                              onTap: () {
                                Navigator.pop(context);
                              },

                              child: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                                size: 25,
                              ),
                            ),
                          ),

                          const Center(
                            child: Text(
                              'EN VIVOS',
                              textAlign:
                                  TextAlign.center,
                              style: _titleStyle,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      height: 42,

                      child: Stack(
                        children: [
                          Positioned(
                            left: 0,
                            right: 0,
                            top: 0,

                            child: Container(
                              height: 42,

                              decoration: ShapeDecoration(
                                color:
                                    const Color(0xFF222121),

                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                    29,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            left: 50.65,
                            top: 1,

                            child: SizedBox(
                              width: 140.43,

                              child: Text(
                                'Buscar lugar',

                                textAlign:
                                    TextAlign.center,

                                style:
                                    _searchPlaceholderStyle
                                        .copyWith(
                                  color: Colors.white
                                      .withOpacity(
                                    0.51,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            left: 11.51,
                            top: 6,

                            child: SizedBox(
                              width: 35.68,
                              height: 31,

                              child: const Icon(
                                Icons.search,
                                color: Colors.white54,
                                size: 26,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    const LiveEventCard(
                      imageUrl:
                          'https://www.alcaldiasoacha.gov.co/PublishingImages/Paginas/Salto-del-Tequendama-y-Casa-Museo/Salto%20de%20Tequendama.jpg',
                      initials: 'Ly',
                      handle: '@NecroFinder',
                      description:
                          'En vivo desde Cementerio Central',
                      location:
                          'Panteón de los Mártires - 20 km',
                      badgeText:
                          'Actividad ALTA - Bogotá',
                    ),

                    const SizedBox(height: 12),

                    const LiveEventCard(
                      imageUrl:
                          'https://i.pinimg.com/736x/ce/35/3f/ce353fa1935f2247b20376becec7aaa8.jpg',
                      initials: 'No',
                      handle: '@NightWatch',
                      description:
                          'En vivo desde Bosque Encantado',
                      location:
                          'Bosque Misterioso - 12 km',
                      badgeText:
                          'Actividad MEDIA - Bogotá',
                    ),

                    const SizedBox(height: 12),

                    const LiveEventCard(
                      imageUrl:
                          'https://i.pinimg.com/736x/22/40/ce/2240cea2742bb125ecb6248209190126.jpg',
                      initials: 'Ra',
                      handle: '@RavenEyes',
                      description:
                          'En vivo desde Ruta del Terror',
                      location:
                          'Ruta del Silencio - 28 km',
                      badgeText:
                          'Actividad ALTA - Bogotá',
                    ),

                    const SizedBox(height: 12),

                    const LiveEventCard(
                      imageUrl:
                          'https://i.pinimg.com/736x/ef/2d/07/ef2d07d2691c1c16aa49acf0efc87247.jpg',
                      initials: 'Sa',
                      handle: '@ShadowSeek',
                      description:
                          'En vivo desde Cementerio Viejo',
                      location:
                          'Cementerio Viejo - 19 km',
                      badgeText:
                          'Actividad BAJA - Bogotá',
                    ),
                  ],
                ),
              ),
            ),

            
          ),
        ),
      ),
    );
  }
}