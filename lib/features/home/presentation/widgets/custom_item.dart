import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomItem extends StatelessWidget {
  const CustomItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    this.isFavorte = false,
    required this.kcal,
    required this.weight,
  });
  final String image;
  final String name;
  final String price;
  final bool isFavorte;
  final String kcal;
  final String weight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 355,
      height: 107,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10),bottom: Radius.circular(10)),
      ),

      child: Row(
        children: [
          ClipRRect(child: Image.asset(image, width: 173, height: 187)),
          Padding(
            padding: const EdgeInsets.only(left: 12,top: 14,bottom: 12,right: 13),
            child: Column(
             
              children: [Text(name),
               Padding(
            padding: const EdgeInsets.only(left: 16,right: 9),
            child: Row(
              children: [
                SvgPicture.asset("assets/icons/kcal.svg", width: 7, height: 10),
                  SizedBox(width: 1,),
                Text("$kcal kcal", style: Styles.textStyle7_500),
              
                SvgPicture.asset("assets/icons/gm.svg", width: 9, height: 10),
                Text("$weight gm", style: Styles.textStyle7_500),
              
              ],
            ),
          ),
              Text(price,style: Styles.textStyle15_500,)
               ],
              
            ),
          ),
         
        ],
      ),
    );
  }
}
