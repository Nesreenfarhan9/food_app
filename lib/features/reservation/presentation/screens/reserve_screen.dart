import 'package:app_food/features/reservation/presentation/widgets/reservation_button.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_date.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_people.dart';
import 'package:app_food/features/reservation/presentation/widgets/reservation_time.dart';
import 'package:app_food/features/reservation/presentation/widgets/reserve_header.dart';
import 'package:app_food/features/reservation/presentation/widgets/reserve_title.dart';
import 'package:flutter/material.dart';

class ReserveScreen extends StatefulWidget {
  const ReserveScreen({
    super.key,
  });

  @override
  State<ReserveScreen> createState() =>
      _ReserveScreenState();
}

class _ReserveScreenState extends State<ReserveScreen> {
  DateTime selectedDate = DateTime.now();

  String selectedTime = "6:30 pm";

  int selectedPeople = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ReservationButton(
        selectedDate: selectedDate,
        selectedTime: selectedTime,
        selectedPeople: selectedPeople,
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ReserveHeader(),
              const SizedBox(height: 30),
              const ReserveTitle(),
              const SizedBox(height: 10),
              ReservationDate(
                onDateSelected: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),
              const SizedBox(height: 40),
              ReservationTime(
                onTimeSelected: (time) {
                  setState(() {
                    selectedTime = time;
                  });
                },
              ),
              const SizedBox(height: 40),
              ReservationPeople(
                onPeopleSelected: (people) {
                  setState(() {
                    selectedPeople = people;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}