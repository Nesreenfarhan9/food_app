import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/features/home/presentation/Cubit/homeProduct/home_product_cubit.dart';
import 'package:app_food/features/home/presentation/Cubit/productCategory/product_category_cubit.dart';
import 'package:app_food/features/home/presentation/widgets/category_section.dart';
import 'package:app_food/features/home/presentation/widgets/food_section.dart';
import 'package:app_food/features/home/presentation/widgets/home_header.dart';
import 'package:app_food/features/home/presentation/widgets/home_search_textfield.dart';
import 'package:app_food/features/home/presentation/widgets/offer_banner_slider.dart';
import 'package:app_food/features/home/presentation/widgets/page_indicator.dart';
import 'package:app_food/features/home/presentation/widgets/popular_food_section.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController pageController;

  String selectedCategory = "Break Fast";

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void openSearchScreen() {
    context.push(RoutesNames.search, extra: selectedCategory);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),

              const SizedBox(height: 30),

              HomeSearchTextfield(),

              const SizedBox(height: 30),

              OfferBannerSlider(controller: pageController),

              const SizedBox(height: 16),

              PageIndicator(controller: pageController, count: 4),

              const SizedBox(height: 30),

              CategorySection(
                selectedCategory: selectedCategory,
                onCategorySelected: (category) {
                  setState(() {
                    selectedCategory = category;
                  });

                  HomeProductCubit.get(context).getHomeProducts(category);
                  ProductCategoryCubit.get(context).getProduct(category);
                },
              ),

              const SizedBox(height: 30),

              PopularFoodSection(onViewAll: openSearchScreen),

              const SizedBox(height: 30),

              FoodSection(title: selectedCategory),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
