import 'package:app_food/core/routing/routes_names.dart';
import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ReservationButton extends StatelessWidget {
  final DateTime selectedDate;
  final String selectedTime;
  final int selectedPeople;

  const ReservationButton({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedPeople,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 90,
              decoration: const BoxDecoration(
                color: AppColors.grey1,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 40,
            right: 40,
            child: SizedBox(
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                onPressed: () {
                  final String formattedDate =
                      DateFormat(
                    'yyyy-MM-dd',
                  ).format(selectedDate);

                  debugPrint(
                    "DATE: $formattedDate",
                  );

                  debugPrint(
                    "TIME: $selectedTime",
                  );

                  debugPrint(
                    "PEOPLE: $selectedPeople",
                  );

                  context.push(
                    RoutesNames.table,
                    extra: {
                      "date": formattedDate,
                      "time": selectedTime,
                      "numberPeople": selectedPeople,
                    },
                  );
                },
                child: Text(
                  "NEXT",
                  style: Styles.textStyle18_400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}