import 'package:app_food/features/search/presentation/widgets/food_grid.dart';
import 'package:app_food/features/search/presentation/widgets/go_to_cart_button.dart';
import 'package:app_food/features/search/presentation/widgets/search_app_bar.dart';
import 'package:app_food/features/search/presentation/widgets/search_text_field.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({
    super.key,
    required this.category,
  });

  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const GoToCartButton(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 24,
            left: 12,
            right: 12,
          ),
          child: Column(
            children: [
              SearchAppBar(title: category),

              const SizedBox(height: 25),

              SearchTextField(),

              const SizedBox(height: 25),

              Expanded(
                child: FoodGrid(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
