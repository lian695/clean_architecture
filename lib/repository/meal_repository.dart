import 'package:service/data/dtos/meal_dto.dart';
import 'package:service/data/services/meal_service.dart';
import 'package:service/presentation/models/meal_model.dart';

class MealRepository {
  final MealService mealService;
  const MealRepository({required this.mealService});

  Future<MealModel> getSoupInfoRepo() async {
    final MealDto mealDto = await mealService.getSoupInfo();
    return mealDto.toModel();
  }
}
