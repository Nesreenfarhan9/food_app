import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_Choice.dart';
import 'package:flutter/material.dart';

class ReservationTime extends StatefulWidget {
  final ValueChanged<String> onTimeSelected;

  const ReservationTime({
    super.key,
    required this.onTimeSelected,
  });

  @override
  State<ReservationTime> createState() =>
      _ReservationTimeState();
}

class _ReservationTimeState
    extends State<ReservationTime> {
  final List<String> times = [
    "6:30 pm",
    "7:00 pm",
    "7:30 pm",
    "8:00 pm",
    "8:30 pm",
    "9:00 pm",
    "9:30 pm",
    "10:00 pm",
    "10:30 pm",
    "11:00 pm",
    "11:30 pm",
    "12:00 pm",
  ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onTimeSelected(
        times[selectedIndex],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Choose a time for reservation",
            style: Styles.textStyle16_600.copyWith(
              color: AppColors.white.withValues(
                alpha: 0.45,
              ),
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 70,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: times.length,
              separatorBuilder: (_, __) {
                return const SizedBox(width: 13);
              },
              itemBuilder: (context, index) {
                return ReservationChoice(
                  number: times[index],
                  selected: selectedIndex == index,
                  width: 95,
                  height: 70,
                  ontap: () {
                    setState(() {
                      selectedIndex = index;
                    });

                    widget.onTimeSelected(
                      times[index],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}