import 'package:flutter/material.dart';

void main() {
  runApp(const DesafioApp());
}

class DesafioApp extends StatelessWidget {
  const DesafioApp({super.key});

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
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.black,

        body: SafeArea(
          child: SingleChildScrollView(
            physics:
                const ClampingScrollPhysics(),

            padding:
                const EdgeInsets.symmetric(horizontal: 16,vertical: 20,),

            child: Center(
              child: ConstrainedBox(constraints:const BoxConstraints(maxWidth: 360,),
                child: Column(crossAxisAlignment:CrossAxisAlignment.stretch,
                  children: [
                    Row(children: [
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

                        const SizedBox(width: 12),
                        const Expanded(child: Text('DESAFÍO ASIGNADO',
                            textAlign:TextAlign.center,
                            overflow:TextOverflow.ellipsis,style: TextStyle(color:Colors.white,fontSize: 22,
                              fontFamily:'SF Pro Rounded',
                              fontWeight:FontWeight.w500,height: 1.55,letterSpacing:3.96,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                    Container(width: double.infinity,height: 140,
                      decoration: BoxDecoration(color:const Color(0xFF111111),
                        borderRadius:BorderRadius.circular(22),
                        border: Border.all(color: const Color(0xFF3A0000,),
                        ),
                      ),
                      child: Row(
                        children: [Container(width: 120,margin:const EdgeInsets.all(12),
                            decoration:BoxDecoration(borderRadius:BorderRadius.circular(16),
                              image:const DecorationImage(
                                image:NetworkImage(
                                  'https://i.pinimg.com/736x/b3/4a/d4/b34ad4fd5bcbced41d7f340c539cd4d7.jpg',
                                ),

                                fit:
                                    BoxFit.cover,
                              ),
                            ),
                          ),

                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.only( right: 16,),
                              child: Column( mainAxisAlignment:MainAxisAlignment.center,
                                crossAxisAlignment:CrossAxisAlignment.start,
                                children: const [
                                  Text('SOMBRAS EN EL PUENTE',
                                    style:TextStyle(color: Colors.white,fontSize:18,fontWeight:FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox( height:10),
                                  Text('Investiga las sombras que aparecen cerca del puente abandonado.',
                                    style:
                                        TextStyle(color: Colors.white70,
                                      fontSize:13,),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    Container(
                      padding:const EdgeInsets.all(18),
                      decoration: BoxDecoration(color:
                            const Color(0xFF111111),
                        borderRadius:BorderRadius.circular(18),
                        border: Border.all(color:const Color(0xFF3A0000,),
                        ),
                      ),
                      child: Column(crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          const Text('DESCRIPCIÓN',style: TextStyle(color:Color(0xFF8E0606),
                              fontSize: 16,fontWeight:FontWeight.w500,
                            ),
                          ),
                          const SizedBox(
                              height: 14),
                          const Text(
                            'En el viejo puente de los suspiros se han reportado sombras extrañas moviéndose en la madrugada.',

                            style: TextStyle(color:Colors.white,fontSize: 13,height: 1.5,),
                          ),

                          const SizedBox(height: 14),
                          Text(
                            'Encuentra el lugar, captura evidencia y demuestra tu valentía.',

                            style: TextStyle(color: Colors.white.withOpacity(0.5),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    Container(
                      padding:const EdgeInsets.all(18),
                      decoration: BoxDecoration(color:const Color( 0xFF111111),
                        borderRadius:BorderRadius.circular(18),border: Border.all(color:const Color(0xFF3A0000,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment:CrossAxisAlignment.start,
                        children: [
                          const Text('SUBE TU EVIDENCIA',
                            style: TextStyle( color:Color(0xFF8E0606),
                              fontSize: 15,
                              fontWeight:FontWeight.w500,),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Comparte una foto o video como prueba.',

                            style: TextStyle( color:Colors.white,fontSize: 12,),),
                          const SizedBox(height: 18),
                          Container(height: 170,width:double.infinity,
                            decoration: BoxDecoration(borderRadius:BorderRadius.circular(16),
                              border:Border.all(color: const Color(0xFF3A0000,),
                              ),
                            ),
                            child: Column(mainAxisAlignment:MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.upload_rounded,
                                  color:
                                      Colors.grey,
                                  size: 70,
                                ),
                                const SizedBox(height:18),
                                Text(
                                  'ARRASTRA TU ARCHIVO\nO HAZ CLIC PARA SELECCIONAR',
                                  textAlign:TextAlign.center,
                                  style:
                                      TextStyle(color: Colors.white.withOpacity(0.3),
                                    fontSize:10,letterSpacing:1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding:const EdgeInsets.all(16),
                      decoration: BoxDecoration(color:const Color(0xFF111111),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color:const Color(0xFF3A0000,
                          ),
                        ),
                      ),

                      child: Column(
                        children: [
                          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('RECOMPENSA',
                                style:TextStyle(color: Color(0xFF8E0606),
                                  fontSize: 15,),),
                              Text('+250 XP',style:TextStyle(color: Colors.white,),
                              ),
                            ],
                          ),

                          const SizedBox(
                              height: 16),

                          Container(
                            height: 45,

                            decoration:
                                BoxDecoration(
                              gradient:
                                  const LinearGradient(
                                colors: [
                                  Color(
                                      0xFF5C0000),

                                  Color(
                                      0xFFB00000),
                                ],
                              ),

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          14),
                            ),

                            child:
                                const Center(
                              child: Text(
                                'SUBIR DESAFÍO',

                                style:
                                    TextStyle(
                                  color: Colors
                                      .white,

                                  fontSize:
                                      13,

                                  fontWeight:
                                      FontWeight
                                          .w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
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