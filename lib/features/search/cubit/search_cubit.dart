import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:take_exam/features/search/cubit/search_state.dart';
import 'package:take_exam/features/search/model/restaurant_model.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchLoadingState()) {
    seeRestaurant();
  }

  void search(String input) async {
    try {
      final result = await rootBundle.loadString("assets/mock/mock_data.json");
      ReastaurantModel search = ReastaurantModel(restaurant: []);

      final Map<String, dynamic> data = json.decode(result);

      final ReastaurantModel reastaurantModel = ReastaurantModel.fromJson(data);
      for (var i = 0; i < reastaurantModel.restaurant.length; i++) {
        if (reastaurantModel.restaurant[i].name.toLowerCase().contains(
              input.toLowerCase(),
            ) &&
            !search.restaurant.contains(reastaurantModel.restaurant[i])) {
          search.restaurant.add(reastaurantModel.restaurant[i]);
        }
      }

      emit(SearchedFinishedState(search));
    } catch (e) {}
  }

  Future<void> seeRestaurant() async {
    emit(SearchLoadingState());
    await Future.delayed(Duration(seconds: 1));
    try {
      final result = await rootBundle.loadString("assets/mock/mock_data.json");

      final Map<String, dynamic> data = json.decode(result);

      final ReastaurantModel reastaurantModel = ReastaurantModel.fromJson(data);

      emit(SearchSuccessState(reastaurantModel: reastaurantModel));
    } catch (error) {
      emit(SearchErrorState(errorText: "Please, try again"));
    }
  }
}
