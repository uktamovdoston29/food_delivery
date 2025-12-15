import 'package:take_exam/features/search/model/restaurant_model.dart';

abstract class HomeState {}

class HomeLoadingState extends HomeState {}

class HomeErrorState extends HomeState {
  String errorText;
  HomeErrorState({required this.errorText});
}

class HomeSuccessState extends HomeState {
  final ReastaurantModel reastaurantModel;
  HomeSuccessState({required this.reastaurantModel});
}