import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubit/state_weather_cubit.dart';
import 'package:weather_app/cubit/weather_cubit.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/pages/no_weather_page.dart';
import 'package:weather_app/pages/search_page.dart';
import 'package:weather_app/pages/success_weather_page.dart';

class HomePage extends StatelessWidget {
   HomePage({Key? key}) : super(key: key);
  WeatherModel? weatherdata;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SearchPage();
                  },
                ),
              );
            },
            icon: const Icon(
              Icons.search,
            ),
          ),
        ],
        title: const Text('Weather App'),
      ),
      body: BlocBuilder<WeatherCubit, StateWeatherCubit>(
        builder: (context, state) {
          if (state is StateNoWeatherCubit) {
            return const NoWeatherPage();
          } else if (state is StateLoadingWeatherCubit) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StateSuccessWeatherCubit) {
            weatherdata =
                BlocProvider.of<WeatherCubit>(context).weatherModel!;
            return SuccessWeatherPage(
              weatherData: weatherdata,
            );
          } else {
            return const Center(
              child: Text(
                'something went wrong 😔',
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
