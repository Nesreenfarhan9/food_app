import 'package:app_food/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ProductAppBar extends StatefulWidget {
  const ProductAppBar({super.key});

  @override
  State<ProductAppBar> createState() => _ProductAppBarState();
}

class _ProductAppBarState extends State<ProductAppBar> {
  late bool isFavorite;
  @override
  void initState() {
    
    super.initState();
     isFavorite = false;
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
            borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),),
          child: Image.asset("assets/images/image_banner2.jpg",height: 300,width: double.infinity, fit: BoxFit.fill)),
        Positioned(
          right:20,
          top: 22,
          child: InkWell(
            onTap: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            child: Icon(
                 size: 32, 
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? AppColors.red : AppColors.white,
            
            ),
          ),
        ),
           Positioned(
          top: 10,
          left: 10,
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios,color:AppColors.white ,),
          ),
        ),
      ],
    );
  }
}
