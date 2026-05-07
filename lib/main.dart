import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:service/data/services/meal_service.dart';
import 'package:service/presentation/main_screen.dart';
import 'package:service/presentation/state/meal_bloc.dart';
import 'package:service/repository/meal_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => MealBloc(
          mealRepository: MealRepository(
            mealService: MealService(),
          ),
        ),
        child: MainScreen(),
      ),
    );
  }
}
