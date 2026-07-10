import 'dart:math';

import 'package:app_food/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TableItem extends StatelessWidget {
  const TableItem({
    super.key,
    required this.number,
    required this.seats,
    required this.selected,
    required this.onTap,
  });

  final int number;
  final int seats;
  final bool selected;
  final VoidCallback onTap;

  Color get tableColor {
    return selected
        ? AppColors.red
        : const Color(0xff4A4A4A);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 100,
        height: 100,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ..._buildChairs(),
            Transform.rotate(
              angle: seats == 4 ? pi / 4 : 0,
              child: Container(
                width: seats == 4 ? 45 : 65,
                height: seats == 4 ? 50 : 70,
                decoration: BoxDecoration(
                  color: tableColor,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: AppColors.red.withValues(
                              alpha: .5,
                            ),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ]
                      : [],
                ),
              ),
            ),
            Text(
              "$number",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildChairs() {
    if (seats == 4) {
      return [
        Positioned(
          top: 0,
          child: chair(),
        ),
        Positioned(
          bottom: 0,
          child: chair(),
        ),
        Positioned(
          left: 0,
          child: chair(),
        ),
        Positioned(
          right: 0,
          child: chair(),
        ),
      ];
    }

    return [
      Positioned(
        top: 0,
        left: 18,
        child: chair(),
      ),
      Positioned(
        top: 0,
        right: 18,
        child: chair(),
      ),
      Positioned(
        bottom: 0,
        left: 18,
        child: chair(),
      ),
      Positioned(
        bottom: 0,
        right: 18,
        child: chair(),
      ),
      Positioned(
        left: 0,
        child: chair(),
      ),
      Positioned(
        right: 0,
        child: chair(),
      ),
    ];
  }

  Widget chair() {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: selected
            ? AppColors.red
            : AppColors.grey5,
        shape: BoxShape.circle,
      ),
    );
  }
}