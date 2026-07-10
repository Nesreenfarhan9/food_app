import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class GridItem extends StatefulWidget {
  const GridItem({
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
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(18)),
            child: CachedNetworkImage(
              imageUrl: widget.image,
              width: double.infinity,
              height: 140,
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => Image.asset(
                "assets/images/image_banner2.jpg",
                width: double.infinity,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 13,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.textStyle15_500,
                  ),

                  const SizedBox(height: 5),

                  Text(
                  widget.price,
                    style: Styles.textStyle15_500.copyWith(
                      color: AppColors.yellow,
                    ),
                  ),

                  const Spacer(),

                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department,
                        color: Colors.orange,
                        size: 18,
                      ),

                      const SizedBox(width: 3),

                      Text(
                        "${widget.kcal}",
                        style: Styles.textStyle10_600,
                      ),

                      const SizedBox(width: 10),

                      const Icon(
                        Icons.monitor_weight_outlined,
                        color: Colors.orange,
                        size: 18,
                      ),

                      const SizedBox(width: 3),

                      Text(
                        "${widget.weight}g",
                        style: Styles.textStyle10_600,
                      ),

                      const Spacer(),

                      InkWell(
                        onTap: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color:
                              isFavorite ? AppColors.red : Colors.grey,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
        
      ),
      
    );
  }
}