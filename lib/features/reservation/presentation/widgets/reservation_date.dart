import 'package:app_food/core/theme/app_colors.dart';
import 'package:app_food/core/theme/app_text_styles.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_Choice.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReservationDate extends StatefulWidget {
  final ValueChanged<DateTime> onDateSelected;

  const ReservationDate({
    super.key,
    required this.onDateSelected,
  });

  @override
  State<ReservationDate> createState() => _ReservationDateState();
}

class _ReservationDateState extends State<ReservationDate> {
  static const int _daysToShow = 7;

  late DateTime startDate;
  late DateTime selectedDate;
  late List<DateTime> visibleDates;

  @override
  void initState() {
    super.initState();

    final today = DateTime.now();

    startDate = DateTime(
      today.year,
      today.month,
      today.day,
    );

    selectedDate = startDate;

    _generateVisibleDates();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onDateSelected(selectedDate);
    });
  }

  void _generateVisibleDates() {
    visibleDates = List.generate(
      _daysToShow,
      (index) => startDate.add(
        Duration(days: index),
      ),
    );
  }

  bool _isSameDay(
    DateTime firstDate,
    DateTime secondDate,
  ) {
    return firstDate.year == secondDate.year &&
        firstDate.month == secondDate.month &&
        firstDate.day == secondDate.day;
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2040),
    );

    if (pickedDate == null) {
      return;
    }

    setState(() {
      selectedDate = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
      );

      startDate = selectedDate;

      _generateVisibleDates();
    });

    widget.onDateSelected(selectedDate);
  }

  void _selectFromStrip(DateTime date) {
    setState(() {
      selectedDate = date;
    });

    widget.onDateSelected(selectedDate);
  }

  @override
  Widget build(BuildContext context) {
    final endDate = visibleDates.last;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Spacer(),
              Text(
                "${DateFormat("MMM").format(startDate)} "
                "${startDate.day} - ${endDate.day}",
                style: Styles.textStyle16_600,
              ),
              IconButton(
                onPressed: _pickDate,
                icon: const Icon(
                  Icons.calendar_month_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            "Select the date for reservation",
            style: Styles.textStyle16_600.copyWith(
              color: AppColors.white.withValues(
                alpha: .45,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 70,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: visibleDates.length,
              separatorBuilder: (_, __) {
                return const SizedBox(width: 13);
              },
              itemBuilder: (context, index) {
                final date = visibleDates[index];

                return ReservationChoice(
                  number: "${date.day}",
                  dayName: DateFormat("E").format(date),
                  selected: _isSameDay(
                    date,
                    selectedDate,
                  ),
                  width: 50,
                  height: 70,
                  ontap: () {
                    _selectFromStrip(date);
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