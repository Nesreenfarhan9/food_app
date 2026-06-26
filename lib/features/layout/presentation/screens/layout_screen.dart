import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/cart/presentation/screens/cart_screen.dart';
import 'package:app_food/features/home/presentation/screens/home_screen.dart';
import 'package:bottom_navy_bar/bottom_navy_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    HomeScreen(),
    CartScreen(),
    HomeScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavyBar(
        selectedIndex: currentIndex,
        backgroundColor: AppColors.grey, 
        onItemSelected: (index) {
          setState(() {
            currentIndex =index;
          });
         
        },
           items: [
            BottomNavyBarItem(
              
              icon: SvgPicture.asset( "assets/icons/map_restaurant.svg",   width: 24,
              height: 24,), 
              title:Text("Home", style: Styles.textStyle19_500,), activeColor: AppColors.yellow),
                BottomNavyBarItem(
              icon: SvgPicture.asset(  "assets/icons/Group.svg",   width: 24,
              height: 24,), 
              title:Text("Order", style: Styles.textStyle19_500,),activeColor: AppColors.yellow),
                BottomNavyBarItem(
              icon: Icon(Icons.shopping_cart,color: AppColors.white,),
              title:Text("Cart", style: Styles.textStyle19_500,),activeColor: AppColors.yellow),
                BottomNavyBarItem(
              icon: SvgPicture.asset( "assets/icons/uil_setting.svg",   width: 24,
              height: 24,), 
              title:Text("Settings", style: Styles.textStyle19_500,),activeColor: AppColors.yellow),
              
           ],
      ),
    );
  }
}
