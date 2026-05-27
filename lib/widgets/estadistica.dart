import 'package:flutter/material.dart';

class Estadistica extends StatelessWidget {
  final String numero;
  final String texto;
  const Estadistica({
    super.key,
    required this.numero,
    required this.texto,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(numero,
          style: const TextStyle( color: Colors.white,fontSize: 22,fontWeight: FontWeight.bold,),
        ),
        const SizedBox(height: 5),
        Text(texto,
          style: const TextStyle( color: Colors.white54,fontSize: 11,),
        ),
      ],
    );
  }
}