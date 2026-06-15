import 'package:app_food/app/app_builder.dart';
import 'package:app_food/core/helpers/utils/set_up.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

   setup();

  runApp(const AppBuilder());
}