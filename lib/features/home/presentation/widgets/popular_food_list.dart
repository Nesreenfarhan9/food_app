import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/core/widgets/custom_loading.dart';
import 'package:app_food/features/home/presentation/Cubit/homeProduct/home_product_cubit.dart';
import 'package:app_food/features/home/presentation/widgets/popular_food_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularFoodList extends StatelessWidget {
  const PopularFoodList({super.key, required this.onViewAll});

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeProductCubit, HomeProductState>(
      builder: (context, state) {
        if (state is HomeProductLoading) {
          return CustomLoading();
        }
        if (state is HomeProductFailure) {
          return SizedBox(
            height: 100,
            child: Center(child: Text(state.message)),
          );
        }
        if (state is HomeProductEmpty) {
          return const SizedBox(
            height: 255,
            child: Center(child: Text("No products found",style: Styles.textStyle26_600)),
          );
        }
        if (state is HomeProductSuccess) {
          return SizedBox(
            height: 255,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.products.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                if (index == state.products.length) {
                  return GestureDetector(
                    onTap: onViewAll,
                    child: Container(
                      width: 173,
                      decoration: BoxDecoration(
                        color: AppColors.grey,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 30,
                            color: AppColors.white,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "View All",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final product = state.products[index];

                return PopularFoodItem(
                  image: product.imageUrl,
                  name: product.name,
                  price: "\$${product.price}",
                  kcal: product.totalCalories.toString(),
                  weight: product.weight.toString(),
                );
              },
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}
