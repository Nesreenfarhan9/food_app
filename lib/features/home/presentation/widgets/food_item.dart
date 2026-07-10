import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/home/data/model/popular/product_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FoodItem extends StatefulWidget {
  const FoodItem({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.kcal,
    required this.weight, 
    required this.product,
  });

  final String image;
  final String name;
  final String price;
  final String kcal;
  final String weight;
  final ProductModel product;

  @override
  State<FoodItem> createState() => _FoodItemState();
}

class _FoodItemState extends State<FoodItem> {
  late bool isFavorite;
  

  @override
  void initState() {
    super.initState();
    isFavorite = false;
  }
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(RoutesNames.produce,extra: widget.product);
      },
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: AppColors.grey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(16),
              ),
              child: SizedBox(
                width: 130,
                height: 150,
                child: CachedNetworkImage(
                  imageUrl: widget.image,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      const Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Image.asset(
                    "assets/images/image_banner2.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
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

                        const SizedBox(width: 16),

                        const Icon(
                          Icons.monitor_weight_outlined,
                          color: Colors.orange,
                          size: 22,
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
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? AppColors.red : Colors.grey,
                            size: 24,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    Text(
                      widget.price,
                      style: Styles.textStyle20_700.copyWith(
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
