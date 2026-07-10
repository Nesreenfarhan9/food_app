import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PopularFoodItem extends StatefulWidget {
  PopularFoodItem({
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
  State<PopularFoodItem> createState() => _PopularFoodItemState();
}

class _PopularFoodItemState extends State<PopularFoodItem> {
  late bool isFavorte;

  @override
  void initState() {
    super.initState();
    isFavorte = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: CachedNetworkImage(
              imageUrl: widget.image,
              width: double.infinity,
              height: 170,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Image.asset(
                "assets/images/image_banner2.jpg",
                width: double.infinity,
                height: 160,
                fit: BoxFit.cover,
              ),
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

                const SizedBox(height: 10),

                 Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        color: Colors.orange,
                        size: 22,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        "${widget.kcal} kcal",
                        style: Styles.textStyle10_600,
                      ),

                      const SizedBox(width: 10),

                      const Icon(
                        Icons.monitor_weight_outlined,
                        color: Colors.orange,
                        size: 16,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        "${widget.weight} gm",
                        style: Styles.textStyle10_600,
                      ),

                    const Spacer(),

                    InkWell(
                      onTap: () {
                        setState(() {
                          isFavorte = !isFavorte;
                        });
                      },
                      child: Icon(
                        isFavorte
                            ? Icons.favorite
                            : Icons.add_circle_outline_outlined,
                        color: isFavorte ? AppColors.red : Colors.grey,
                      ),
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
