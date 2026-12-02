import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/state_weather_cubit.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherCubit extends Cubit<StateWeatherCubit> {
  WeatherCubit() : super(StateNoWeatherCubit());
  WeatherService service = WeatherService();
  WeatherModel? weatherModel;
  String? cityName;
  void getWeater({required cityName}) async {
    emit(StateLoadingWeatherCubit());
    try {
      weatherModel = await WeatherService().getWeather(cityName: cityName);
      emit(StateSuccessWeatherCubit());
    } on Exception catch (e) {
      log(e.toString());
      emit(StateFailerWeatherCubit());  
    }
  }
}
