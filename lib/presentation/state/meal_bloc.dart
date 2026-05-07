import 'package:bloc/bloc.dart';
import 'package:service/presentation/models/meal_model.dart';
import 'package:service/repository/meal_repository.dart';

part 'meal_event.dart';
part 'meal_state.dart';

class MealBloc extends Bloc<MealEvent, MealState> {
  final MealRepository mealRepository;

  MealBloc({required this.mealRepository}) : super(const MealState()) {
    on<GetSoupDataEvent>(_getSoupDataEvent);
  }

  Future<void> _getSoupDataEvent(
      GetSoupDataEvent event, Emitter<MealState> emit) async {
    emit(state.copyWith(inProgress: true));
    final mealModel = await mealRepository.getSoupInfoRepo();
    emit(state.copyWith(inProgress: false, meal: mealModel));
  }
}
