import 'package:app_food/core/widgets/custom_loading.dart';
import 'package:app_food/features/home/presentation/Cubit/categoryCubit/category_cubit.dart';
import 'package:app_food/features/home/presentation/widgets/category_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final Map<String, String> categoryImage = {
      "Break Fast": "assets/images/breakfast.jpeg",
      "Lunch": "assets/images/lunch.jpeg",
      "Dinner": "assets/images/dinner.jpeg",
      "Healthy": "assets/images/health.jpeg",
    };

    return BlocBuilder<CategoryCubit, CategoryState>(
      builder: (context, state) {
        

        if (state is CategoryloadingState) {
          return CustomLoading();
        }

        if (state is CategoryFailureState) {
          return SizedBox(
            height: 100,
            child: Center(
              child: Text(state.messegeError),
            ),
          );
        }

        if (state is CategorySuccessState) {
          return SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: state.category.length,
              separatorBuilder: (_, __) => const SizedBox(width: 26),
              itemBuilder: (context, index) {
                final item = state.category[index];

                return CategoryItem(
                  image: categoryImage[item.category] ??
                      "assets/images/breakfast.jpeg",
                  text: item.category,
                  isSelected: selectedCategory == item.category,
                  onTap: () {
                    onCategorySelected(item.category);
                  },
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

