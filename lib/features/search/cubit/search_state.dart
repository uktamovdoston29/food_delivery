import 'package:take_exam/features/search/model/restaurant_model.dart';

abstract class SearchState {}

class SearchLoadingState extends SearchState {}

class SearchErrorState extends SearchState {
  String errorText;
  SearchErrorState({required this.errorText});
}

class SearchSuccessState extends SearchState {
  final ReastaurantModel reastaurantModel;
  SearchSuccessState({required this.reastaurantModel});
}

class SearchedLoadingState extends SearchState {}

class SearchedFinishedState extends SearchState {
  final ReastaurantModel reastaurantModel;

  SearchedFinishedState (this.reastaurantModel);
}
