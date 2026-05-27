import 'package:flutter/material.dart';

class OpcionPerfil extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;

  const OpcionPerfil({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(12),
      child: Container( margin: const EdgeInsets.only( bottom: 15,),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration( color: const Color(0xFF0D0D0D),
          borderRadius: BorderRadius.circular(12),
          border: Border.all( color: Colors.white10,),
        ),

        child: Row( children: [
            Container( padding: const EdgeInsets.all(12),
              decoration: BoxDecoration( color: Colors.red.withValues( alpha: 0.12,),
                borderRadius: BorderRadius.circular(10),),
              child: Icon( icon, color: const Color(0xFF8B0000), size: 24,),
            ),

            const SizedBox(width: 15),

            Expanded(child: Column(crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  Text( title,
                    style: const TextStyle( color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(subtitle,
                    style: const TextStyle( color: Colors.white54, fontSize: 12,),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 16,),
          ],
        ),
      ),
    );
  }
}