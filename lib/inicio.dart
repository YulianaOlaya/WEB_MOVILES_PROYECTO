import 'package:flutter/material.dart';
import 'comunidad.dart';
import 'exploracion.dart';

class Inicio extends StatelessWidget {
  //Estos es lo de figma
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 352,
          height: 516,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Color(0x3F000000),
                blurRadius: 4,
                offset: Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),

          child: Stack(
            children: [
              Positioned(
                left: 1,
                top: 200,

                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Exploracion(),
                      ),
                    );
                  },
                  child: Container(
                    width: 350,
                    height: 350,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("lib/img/Logo.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
