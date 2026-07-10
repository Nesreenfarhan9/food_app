
import 'package:flutter/material.dart';

class ReserveHeader extends StatelessWidget {
  const ReserveHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(35),
            bottomRight: Radius.circular(35),
          ),
          child: Image.asset(
            "assets/images/reserved.png",
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
          ),
        ),

       
        
      ],
    );
  }
}