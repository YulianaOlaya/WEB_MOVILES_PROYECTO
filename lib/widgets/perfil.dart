import 'package:flutter/material.dart';

class Perfil extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  const Perfil({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack( 
          children: [ Container(width: 95,height: 95,decoration: BoxDecoration(shape: BoxShape.circle,
                border: Border.all(color: Colors.red.withValues(alpha: 0.3,),),
              ),
              child: CircleAvatar(backgroundColor:const Color(0xFF111111),
                backgroundImage: NetworkImage(imageUrl),),
            ),
            Positioned(bottom: 0,right: 0,
              child: Container(width: 22,height: 22,
                decoration: BoxDecoration(color: Colors.green,
                  borderRadius:BorderRadius.circular(20),
                  border: Border.all(color: Colors.black, width: 2,),
                ),
                child: const Icon( Icons.check,color: Colors.white,size: 14,),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text( title,style: const TextStyle( color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold,),
        ),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white60, fontSize: 13, height: 1.6,),
        ),
      ],
    );
  }
}