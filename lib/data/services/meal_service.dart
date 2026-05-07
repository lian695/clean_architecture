import 'package:service/data/constants/meal_constants.dart';
import 'package:service/data/dtos/meal_dto.dart';

class MealService {
  Future<MealDto> getSoupInfo() async {
    await Future.delayed(const Duration(seconds: 3));
    final jsonData = MealConstants.soupIngredient;
    return MealDto(
      carrotCount: jsonData['carrot'],
      onionAmount: jsonData['onion'],
      potatoAmount: jsonData['potato'],
      saltAmount: jsonData['salt'],
      meatAmount: jsonData['meat'],
    );
  }
}
