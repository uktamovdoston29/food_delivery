import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_exam/features/home/cubit/home_state.dart';
import 'package:take_exam/features/search/model/restaurant_model.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    seeRestaurant();
  }

  Future<void> seeRestaurant() async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 1));
    try {
      final result = await rootBundle.loadString("assets/mock/mock_data.json");

      final Map<String, dynamic> data = json.decode(result);

      final ReastaurantModel reastaurantModel = ReastaurantModel.fromJson(data);

      emit(HomeSuccessState(reastaurantModel: reastaurantModel));
    } catch (error) {
      emit(HomeErrorState(errorText: "Please, try again"));
    }
  }
}
