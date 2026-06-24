import 'package:app_food/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SearchTextField extends StatelessWidget {
   SearchTextField({super.key});
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  CustomTextField(
      hintText: "Search For food...",
      controller: searchController,
      obscureText: false,
      prefixIcon: Padding(
        padding: const EdgeInsets.all(14),
        child: SvgPicture.asset(
          "assets/icons/search.svg",
        ),
      ),
    );
  }
  }
