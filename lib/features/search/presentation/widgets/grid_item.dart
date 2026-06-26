import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GridItem extends StatefulWidget {
  GridItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.kcal,
    required this.weight,
  });

  final String image;
  final String name;
  final String price;
  final String kcal;
  final String weight;

  @override
  State<GridItem> createState() => _GridItemState();
}

class _GridItemState extends State<GridItem> {
  late bool isFavorte;

  @override
  void initState() {
    super.initState();
    isFavorte = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 175,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(
              widget.image,
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Styles.textStyle15_500,
                      ),
                    ),
                    Text(widget.price, style: Styles.textStyle15_500),
                  ],
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    Image.asset("assets/images/K.png", width: 12),

                    const SizedBox(width: 4),

                    Text("${widget.kcal} kcal", style: Styles.textStyle7_500),

                    const SizedBox(width: 10),

                    Image.asset("assets/images/weight.png", width: 12),

                    const SizedBox(width: 4),

                    Text("${widget.weight} gm", style: Styles.textStyle7_500),

                    const Spacer(),

                    IconButton(
                      onPressed: () {
                         setState(() {
                        isFavorte = !isFavorte;
                      });
                 
                      },
                      icon:Icon( isFavorte
                          ? Icons.favorite
                          : Icons.add_circle_outline_outlined,
                      color: isFavorte ? AppColors.red : Colors.grey,)
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
