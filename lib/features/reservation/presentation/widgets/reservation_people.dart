import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_Choice.dart';
import 'package:flutter/material.dart';

class ReservationPeople extends StatefulWidget {
  final ValueChanged<int> onPeopleSelected;

  const ReservationPeople({
    super.key,
    required this.onPeopleSelected,
  });

  @override
  State<ReservationPeople> createState() =>
      _ReservationPeopleState();
}

class _ReservationPeopleState
    extends State<ReservationPeople> {
  final List<int> people = [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
  ];

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onPeopleSelected(
        people[selectedIndex],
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
            "Number Of people",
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
              itemCount: people.length,
              separatorBuilder: (_, __) {
                return const SizedBox(width: 13);
              },
              itemBuilder: (context, index) {
                return ReservationChoice(
                  number: people[index].toString(),
                  selected: selectedIndex == index,
                  width: 50,
                  height: 70,
                  ontap: () {
                    setState(() {
                      selectedIndex = index;
                    });

                    widget.onPeopleSelected(
                      people[index],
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