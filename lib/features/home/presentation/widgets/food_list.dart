import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/core/widgets/custom_loading.dart';
import 'package:app_food/features/home/presentation/Cubit/productCategory/product_category_cubit.dart';
import 'package:app_food/features/home/presentation/widgets/food_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FoodList extends StatelessWidget {
  const FoodList({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCategoryCubit, ProductCategoryState>(
      builder: (context, state) {
        if (state is ProductLoadingState) {
          return CustomLoading();
        }
        if (state is ProductFailureState) {
          return SizedBox(
            height: 100,
            child: Center(child: Text(state.messageError)),
          );
        }
        if (state is ProductEmptyState) {
          return const SizedBox(
            height: 255,
            child: Center(
              child: Text("No products found", style: Styles.textStyle26_600),
            ),
          );
        }
        if (state is ProductSuccessState) {
          return ListView.separated(
            shrinkWrap: true,
           // physics: const NeverScrollableScrollPhysics(),
              physics: const ClampingScrollPhysics(),
            itemCount: state.products.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final product = state.products[index];

              return FoodItem(
                image: product.imageUrl,
                name: product.name,
                price: "\$${product.price}",
                kcal: product.totalCalories.toString(),
                weight: product.weight.toString(),
                product: product,
               
              );
            },
          );
        }
        return const SizedBox();
      },
    );
  }
}
