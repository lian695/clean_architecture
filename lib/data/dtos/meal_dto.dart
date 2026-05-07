import 'package:service/presentation/models/meal_model.dart';

class MealDto {
  final dynamic carrotCount;
  final dynamic onionAmount;
  final dynamic potatoAmount;
  final dynamic saltAmount;
  final dynamic meatAmount;

  MealDto({
    required this.carrotCount,
    required this.onionAmount,
    required this.potatoAmount,
    required this.saltAmount,
    required this.meatAmount,
  });

  MealModel toModel() {
    return MealModel(
      carrotCount: carrotCount as int,
      meatAmount: meatAmount as double,
      saltedPotatoAmount: (saltAmount as double) * (potatoAmount as int),
      onionAmount: onionAmount as int,
    );
  }
}
