import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/perfil.dart';
import 'package:flutter_application_1/widgets/opcion_perfil.dart';
import 'package:flutter_application_1/widgets/estadistica.dart';

class Usuariopf extends StatelessWidget {
  const Usuariopf({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold( backgroundColor: Colors.black,

        appBar: AppBar( backgroundColor: Colors.black, elevation: 0, centerTitle: true,

          title: const Text('PERFIL',
            style: TextStyle( color: Colors.white, letterSpacing: 4, fontWeight: FontWeight.w300,
            ),
          ),

          leading: const Icon( Icons.arrow_back_ios, color: Colors.white,),
          actions: const [
            Padding(padding: EdgeInsets.only(right: 15),
              child: Icon( Icons.more_vert, color: Colors.white,),),
          ],
        ),

        body: SingleChildScrollView(
          child: Padding( padding: const EdgeInsets.all(20),
            child: Column( children: [
              
              
              const Perfil(
                title: "Howard Gutierrez",
                subtitle:"Explorador urbano y buscador "
                "de relatos paranormales nivel Colombia.",
                imageUrl:"https://st4.depositphotos.com/3235295/31322/i/450/depositphotos_313228316-stock-photo-red-color-filter-version-of.jpg",),
                const SizedBox(height: 35),

                Container(padding: const EdgeInsets.symmetric(vertical: 20, ),
                  decoration: BoxDecoration( color: const Color(0xFF0D0D0D),

                    borderRadius: BorderRadius.circular(12),
                    border: Border.all( color: Colors.white10, ),
                  ),

                  child: const Row(mainAxisAlignment:MainAxisAlignment.spaceAround,
                    children: [
                      Estadistica(
                        numero: "40",
                        texto: "Exploraciones",
                      ),
                      Estadistica(
                        numero: "32",
                        texto: "Señales",
                      ),
                      Estadistica(
                        numero: "15",
                        texto: "Rutas",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                const Align(alignment: Alignment.centerLeft,
                  child: Text( "Opciones",
                   style: TextStyle( color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold,),),
                ),
                const SizedBox(height: 20),

                OpcionPerfil(
                  title: 'Seguidores',
                  subtitle:'Personas que siguen tus exploraciones',
                  icon: Icons.groups_outlined,
                  onTap: () {
                    debugPrint('Seguidores');
                  },
                ),

                OpcionPerfil(
                  title: 'Historial',
                  subtitle:'Lugares visitados y rutas guardadas',
                  icon: Icons.location_on_outlined,
                  onTap: () {
                    debugPrint('Historial');
                  },
                ),

                OpcionPerfil(
                  title: 'Configuraciones',
                  subtitle:'Preferencias y ajustes de cuenta',
                  icon: Icons.settings_outlined,
                  onTap: () {
                    debugPrint('Configuraciones');
                  },
                ),

                OpcionPerfil(
                  title: 'Actividad',
                  subtitle:'Tus últimas exploraciones y señales',
                  icon: Icons.history,
                  onTap: () {
                    debugPrint('Actividad');
                  },
                ),

                const SizedBox(height: 35),

                Row( children: [
                    Expanded( child: Container( height: 45,
                        decoration: BoxDecoration( color: const Color( 0xFF111111),
                          borderRadius: BorderRadius.circular( 8),
                          border: Border.all(color: Colors.white10, ),
                        ),

                        child: const Row( mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon( Icons.edit,color: Colors.white54,size: 18, ),
                            SizedBox(width: 8), Text("Editar",
                              style: TextStyle( color: Colors.white70,),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),
                    Expanded( child: Container(height: 45,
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
                          borderRadius:BorderRadius.circular(8),),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, color: Colors.white,size: 18,),
                            SizedBox(width: 8),

                            Text("Cerrar",
                              style: TextStyle(color: Colors.white, ),),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),


      
      
      ),
    );
  }
}