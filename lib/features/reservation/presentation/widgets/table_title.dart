import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class TableTitle extends StatelessWidget {
  const TableTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Text("now its time to choose your table",style: Styles.textStyle18_500,)
    ],);
  }
}