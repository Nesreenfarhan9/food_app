import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/cart/presentation/widgets/quantity_selector.dart';
import 'package:flutter/material.dart';


class CartItem extends StatefulWidget {
  const CartItem({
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
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  late bool isFavorite;
  @override
  void initState() {
    super.initState();
    isFavorite = false;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          /// Image
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(16),
            ),
            child: Image.asset(
              widget.image,
              width: 120,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.textStyle15_500,
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Image.asset("assets/images/K.png", width: 12, height: 12),

                      const SizedBox(width: 4),

                      Text("${widget.kcal} kcal", style: Styles.textStyle7_500),

                      const SizedBox(width: 12),

                      Image.asset(
                        "assets/images/weight.png",
                        width: 12,
                        height: 12,
                      ),

                      const SizedBox(width: 4),

                      Text("${widget.weight} gm", style: Styles.textStyle7_500),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? AppColors.red : Colors.grey,
                          size: 20,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.price,
                        style: Styles.textStyle20_700.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      QuantitySelector(),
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
