part of 'meal_bloc.dart';

class MealState {
  final bool inProgress;
  final MealModel? meal;

  const MealState({this.inProgress = true, this.meal});

  MealState copyWith({bool? inProgress, MealModel? meal}) {
    return MealState(
      inProgress: inProgress ?? this.inProgress,
      meal: meal ?? this.meal,
    );
  }
}
